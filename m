From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Tue, 16 Feb 2021 20:37:57 +0000
Message-ID: <113185.c780103234@nixpkgs.nixlore.dev>
In-Reply-To: <113185@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#issuecomment-780103234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113185` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- libreddit: log https://termbin.com/dms56 <https://termbin.com/dms56>

darwin patch:
```diff
diff --git a/pkgs/servers/libreddit/default.nix b/pkgs/servers/libreddit/default.nix
index a76c6a6de1f..7957d7ad4a2 100644
--- a/pkgs/servers/libreddit/default.nix
+++ b/pkgs/servers/libreddit/default.nix
@@ -1,6 +1,8 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -16,6 +18,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "00m6npb9rahzk6nmhp10cn2ia3qbimvfiybk2d0x3d8wf21w84rn";
 
+  buildInputs = lib.optional stdenv.isDarwin Security;
+
   meta = with lib; {
     description = "Private front-end for Reddit";
     homepage = "https://github.com/spikecodes/libreddit";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b748e2eb7ec..1a4d38dd788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6009,7 +6009,9 @@ in
 
   libzmf = callPackage ../development/libraries/libzmf {};
 
-  libreddit = callPackage ../servers/libreddit { };
+  libreddit = callPackage ../servers/libreddit {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   libreswan = callPackage ../tools/networking/libreswan { };
 
```
