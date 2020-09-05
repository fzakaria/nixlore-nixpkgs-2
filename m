From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc job fails on release
Date: Sat, 05 Sep 2020 02:00:29 +0000
Message-ID: <97170.c687519884@nixpkgs.nixlore.dev>
In-Reply-To: <97170@nixpkgs.nixlore.dev>
References: <97170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97170#issuecomment-687519884
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be quickly fixed with a change like the following:

I'm testing on `master` on commit 32a898bb1, and this could be fixed by a quick change like the following:

```diff
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3c1f3ef5647..513ef0fc21c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -189559,7 +189559,6 @@ self: {
        '';
        description = "Conversion between markup formats";
        license = stdenv.lib.licenses.gpl2Plus;
-       hydraPlatforms = stdenv.lib.platforms.none;
        maintainers = with stdenv.lib.maintainers; [ peti ];
      }) {};
 
```

This removes the `hydraPlatforms = none` line in `haskellPackages.pandoc_2_10_1`.

This at least lets the following command succeed:

```console
$ nix-build pkgs/top-level/release.nix -A pandoc.x86_64-linux --show-trace
/nix/store/9jf59c1ickkq572jl8ykq6d01h7mnfvd-pandoc-2.10.1
```

I think the above command (`nix-build pkgs/top-level/release.nix -A unstable`) should also succeed.

However, `hackage-packages.nix` is an auto-generated file, so it is possible this change will be reverted next time the file is auto-generated.  However, if the plan is to fix this problem, and then immediately branch off for 20.09, then maybe this is fine for now, since in general `hackage-packages.nix` doesn't get regenerated on the release branches.

I've seen the `hackage2nix` tool set `hydraPlatforms = none` for various reasons before, but I'm not sure what could be going on here.  Maybe @maralorn or @peti would know?
