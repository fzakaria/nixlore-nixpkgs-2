From: "FalsePattern" <FalsePattern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Wed, 08 Oct 2025 14:13:00 +0000
Message-ID: <217119.c3381751179@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-3381751179
X-GitHub-Login: FalsePattern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For SteamVR specifically, as an alternative workaround to patching amdgpu, you can strip the setcap protections from the bwrap binary used for launching steam, and also replacing steam's own bwrap binary with a symlink to this modified bwrap.
Example:
steam.nix (nixos configuration)
```nix
{pkgs, ...}: let
patchedBwrap = pkgs.bubblewrap.overrideAttrs (o: {
  patches = (o.patches or []) ++ [
    ./bwrap.patch
  ];
});
in {
  programs.steam = {
    enable = true;
    package = pkgs.steam.override {
      buildFHSEnv = (args: ((pkgs.buildFHSEnv.override {
        bubblewrap = patchedBwrap;
      }) (args // {
        extraBwrapArgs = (args.extraBwrapArgs or []) ++ [ "--cap-add ALL" ];
      })));
    };
  };
}
```
bwrap.patch:
```diff
diff --git a/bubblewrap.c b/bubblewrap.c
index 8322ea0..4e20262 100644
--- a/bubblewrap.c
+++ b/bubblewrap.c
@@ -868,13 +868,6 @@ acquire_privs (void)
       /* Keep only the required capabilities for setup */
       set_required_caps ();
     }
-  else if (real_uid != 0 && has_caps ())
-    {
-      /* We have some capabilities in the non-setuid case, which should not happen.
-         Probably caused by the binary being setcap instead of setuid which we
-         don't support anymore */
-      die ("Unexpected capabilities but not setuid, old file caps config?");
-    }
   else if (real_uid == 0)
     {
       /* If our uid is 0, default to inheriting all caps; the caller
```
replacing the steam bwrap:
```sh
rm ~/.local/share/Steam/ubuntu12_32/steam-runtime/usr/libexec/steam-runtime-tools-0/srt-bwrap
# home-manager symlink, environment.systemPackages, etc.
ln -s /path/to/patched/bwrap ~/.local/share/Steam/ubuntu12_32/steam-runtime/usr/libexec/steam-runtime-tools-0/srt-bwrap
```

This has been tested to work on nixos-unstable at 2025-10-08, with mesa 25.2.4, and non-beta steam and steamvr releases, with an unmodified kernel.

I'm unsure about this due to the security implication, but would it be possible to ship steam with this bwrap patch in nixpkgs, if users need to explicitly opt in for it via a configuration attribute?
