From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sat, 03 Dec 2022 22:22:21 +0000
Message-ID: <204303.c1336269127@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1336269127
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i linked https://github.com/NixOS/nixpkgs/pull/58327 in the OP

a thing we could try is reorganize all-packages.nix so we don't get infinite recursion

quick POC (added with pkgs.__splicedPackages under wrapBintoolsWith which was giving inf rec)

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e0e798be20..765ce0b92c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8,7 +8,7 @@
 { lib, noSysDirs, config, overlays }:
 res: pkgs: super:
 
-with pkgs;
+(with pkgs;
 
 {
   # A module system style type tag
@@ -15618,6 +15618,9 @@ with pkgs;
 
   yaml-language-server = nodePackages.yaml-language-server;
 
+}) // (with pkgs.__splicedPackages; {
+
+
   # prolog
   yap = callPackage ../development/compilers/yap { };
 
@@ -38170,4 +38173,4 @@ with pkgs;
   aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
 
   widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
-}
+})
```

a issue with that is the use of // so we won't get errors about duplicate attrs and the RHS will override the LHS
