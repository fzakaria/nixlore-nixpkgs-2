From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sun, 09 Jul 2023 07:09:21 +0000
Message-ID: <241339.c1627629128@nixpkgs.nixlore.dev>
In-Reply-To: <241339@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#issuecomment-1627629128
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we could actually get rid of the `package.json`/IFD/`pname`/etc problems with a modest patch to yarn2nix it looks like:

yarn2nix-no-more-ifd.patch
```diff
diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
index 400639a543d..43c9dbe6e6d 100644
--- a/pkgs/development/tools/prettierd/default.nix
+++ b/pkgs/development/tools/prettierd/default.nix
@@ -22,8 +22,6 @@ mkYarnPackage rec {
     hash = "sha256-32wMwkVgO5DQuROWnujVGNeCAUq1D6jJurecsD2ROOU=";
   };
 
-  packageJSON = ./package.json;
-
   nativeBuildInputs = [ makeWrapper ];
 
   buildPhase = ''
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
index e0bd54fd11a..854da527cba 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
@@ -267,7 +267,7 @@ in rec {
   }@attrs:
     let
       package = lib.importJSON packageJSON;
-      pname = package.name;
+      pname = attrs.pname or package.name;
       safeName = reformatPackageName pname;
       version = attrs.version or package.version;
       baseName = unlessNull name "${safeName}-${version}";
@@ -390,10 +390,11 @@ in rec {
 
       meta = {
         inherit (nodejs.meta) platforms;
-      } // lib.optionalAttrs (package ? description) { inherit (package) description; }
+      } // (attrs.meta or (
+           lib.optionalAttrs (package ? description) { inherit (package) description; }
         // lib.optionalAttrs (package ? homepage) { inherit (package) homepage; }
         // lib.optionalAttrs (package ? license) { license = getLicenseFromSpdxId package.license; }
-        // (attrs.meta or {});
+      ));
     });
 
   yarn2nix = mkYarnPackage {
```
I think I'll PR something like that diff since this is definitely not the only package that would benefit from using yarn2nix without IFD or vendoring (until we get new tooling and yarn2nix is no longer necessary)

Edit: The above needs more work since yarn2nix really likes using pname internally and this has implications for that, but I'll work on that in the next day or so
