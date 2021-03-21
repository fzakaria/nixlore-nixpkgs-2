From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: attempt to fix flatpak-spawn --clear-env
Date: Sun, 21 Mar 2021 12:14:18 +0000
Message-ID: <116236.c803567142@nixpkgs.nixlore.dev>
In-Reply-To: <116236@nixpkgs.nixlore.dev>
References: <116236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116236#issuecomment-803567142
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the issue that I wasn't able to run `com.microsoft.Teams` without `--disable-namespace-sandbox --disable-setuid-sandbox`, presumably because of this issue.
I pulled your patch into an overlay, and `flatpak run  com.microsoft.Teams` works now 👍🏼 .

I'm not sure if that's the right approach for it, I'm a NixOS newbie:

`configuration.nix`
```nix
nixpkgs.overlays = [ (import ./flatpak-overlay) ];
```
`flatpak-overlay/default.nix`
```nix
self: super: {
  flatpak = super.flatpak.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      # https://github.com/NixOS/nixpkgs/pull/116236
      ./hardcode-flatpak-path-for-spawn.patch
    ];
  });
}
```

`flatpak-overlay/hardcode-flatpak-path-for-spawn.patch`
```patch
diff --git a/portal/flatpak-portal.c b/portal/flatpak-portal.c
index 7887c57a..a8316f8d 100644
--- a/portal/flatpak-portal.c
+++ b/portal/flatpak-portal.c
@@ -1005,7 +1005,7 @@ handle_spawn (PortalFlatpak         *object,
   else
     env = g_get_environ ();

-  g_ptr_array_add (flatpak_argv, g_strdup ("flatpak"));
+  g_ptr_array_add (flatpak_argv, g_strdup (FLATPAK_BINDIR "/flatpak"));
   g_ptr_array_add (flatpak_argv, g_strdup ("run"));

   sandboxed = (arg_flags & FLATPAK_SPAWN_FLAGS_SANDBOX) != 0;
```
