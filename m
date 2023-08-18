From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvfetcher
Date: Fri, 18 Aug 2023 21:21:45 +0000
Message-ID: <249962.c1684447600@nixpkgs.nixlore.dev>
In-Reply-To: <249962@nixpkgs.nixlore.dev>
References: <249962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249962#issuecomment-1684447600
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Though unfortunately now get a different dep issue:
```
Error: Setup: Encountered missing or private dependencies:
toml-reader >=0.2 && <0.3
```
With this nixpkgs diff
```diff
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3d7bcf49a143..c2e58ca5b662 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -210686,8 +210686,8 @@ self: {
      }:
      mkDerivation {
        pname = "nvfetcher";
-       version = "0.6.1.0";
-       sha256 = "1899x279x236h71infk6h6cxw6sckhzh2z15frq92wpl6viq9qwz";
+       version = "0.6.2.0";
+       sha256 = "sha256-eODngIytJ3CzdeToI4/QI2y/vv2xsL7qazqtl6qy61E=";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -210715,7 +210715,6 @@ self: {
        hydraPlatforms = lib.platforms.none;
        mainProgram = "nvfetcher";
        maintainers = [ lib.maintainers.berberman ];
-       broken = true;
      }) {};
 
   "nvim-hs" = callPackage
```
(Update) I just needed to add `toml-reader` as a dep and now it works.
