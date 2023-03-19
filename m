From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-init: 0.1.1 -> 0.2.0
Date: Sun, 19 Mar 2023 23:56:22 +0000
Message-ID: <222105.patch.f129d39c779f@nixpkgs.nixlore.dev>
In-Reply-To: <222105@nixpkgs.nixlore.dev>
References: <222105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222105/commits/f129d39c779f090a2ee1e284f479e1450e767458
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nix-community/nix-init/compare/v0.1.1...v0.2.0

Changelog: https://github.com/nix-community/nix-init/blob/v0.2.0/CHANGELOG.md
---
 pkgs/tools/nix/nix-init/default.nix         | 50 +++++++++++--
 pkgs/tools/nix/nix-init/get-nix-license.nix | 75 ++++++++++++++++++++
 pkgs/tools/nix/nix-init/license.nix         | 77 ---------------------
 3 files changed, 118 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/tools/nix/nix-init/get-nix-license.nix
 delete mode 100644 pkgs/tools/nix/nix-init/license.nix

diff --git a/pkgs/tools/nix/nix-init/default.nix b/pkgs/tools/nix/nix-init/default.nix
index c60f88022ccc..3453a1b74c66 100644
--- a/pkgs/tools/nix/nix-init/default.nix
+++ b/pkgs/tools/nix/nix-init/default.nix
@@ -1,43 +1,81 @@
 { lib
+, writeText
 , rustPlatform
 , fetchFromGitHub
+, curl
 , installShellFiles
 , makeWrapper
 , pkg-config
+, bzip2
+, libgit2_1_5
+, openssl
+, zlib
 , zstd
 , stdenv
 , darwin
+, spdx-license-list-data
 , nix
 , nurl
-, callPackage
-, spdx-license-list-data
 }:
 
+let
+  get-nix-license = import ./get-nix-license.nix {
+    inherit lib writeText;
+  };
+in
+
 rustPlatform.buildRustPackage rec {
   pname = "nix-init";
-  version = "0.1.1";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nix-init";
     rev = "v${version}";
-    hash = "sha256-x9UrBCnEGz6nI1XGBLjIeiF3qi3EvynAfafiuhQdt9Q=";
+    hash = "sha256-/lH8zO6ah7/HVZ7jOxTgs2iKND1UlGP5EQLtx6JsFxo=";
   };
 
-  cargoHash = "sha256-RUfprANAbj8w8LPRwQEF9SD9fhWb1CEcwbvOa6DX9Xk=";
+  cargoHash = "sha256-jI/hysUq3JGe0hdZTQQw49BfcTWMx6jg+QAkd1QeBv4=";
 
   nativeBuildInputs = [
+    curl
     installShellFiles
     makeWrapper
     pkg-config
   ];
 
   buildInputs = [
+    bzip2
+    curl
+    libgit2_1_5
+    openssl
+    zlib
     zstd
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.Security
+  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
+    darwin.apple_sdk.frameworks.CoreFoundation
   ];
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "reqwest/rustls-tls" ];
+
+  checkFlags = [
+    # requires internet access
+    "--skip=lang::rust::tests"
+  ];
+
+  postPatch = ''
+    mkdir -p data
+    ln -s ${get-nix-license} data/get-nix-license.rs
+  '';
+
+  preBuild = ''
+    cargo run -p license-store-cache \
+      -j $NIX_BUILD_CORES --frozen \
+      data/license-store-cache.zstd ${spdx-license-list-data.json}/json/details
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/nix-init \
       --prefix PATH : ${lib.makeBinPath [ nix nurl ]}
@@ -46,8 +84,6 @@ rustPlatform.buildRustPackage rec {
   '';
 
   GEN_ARTIFACTS = "artifacts";
-  NIX_LICENSES = callPackage ./license.nix { };
-  SPDX_LICENSE_LIST_DATA = "${spdx-license-list-data.json}/json/details";
   ZSTD_SYS_USE_PKG_CONFIG = true;
 
   meta = with lib; {
diff --git a/pkgs/tools/nix/nix-init/get-nix-license.nix b/pkgs/tools/nix/nix-init/get-nix-license.nix
new file mode 100644
index 000000000000..2aa514bd3465
--- /dev/null
+++ b/pkgs/tools/nix/nix-init/get-nix-license.nix
@@ -0,0 +1,75 @@
+# vendored from src/get-nix-license.nix
+
+{ lib, writeText }:
+
+let
+  inherit (lib)
+    attrNames
+    concatMapAttrs
+    concatStringsSep
+    filterAttrs
+    flip
+    id
+    intersectLists
+    licenses
+    mapAttrsToList
+    optionalAttrs
+    pipe
+    warn
+    ;
+
+  licenseMap = flip concatMapAttrs licenses
+    (k: v: optionalAttrs (v ? spdxId && !v.deprecated) { ${v.spdxId} = k; });
+
+  deprecatedAliases = {
+    "AGPL-3.0" = "agpl3Only";
+    "BSD-2-Clause-FreeBSD" = "bsd2WithViews";
+    "BSD-2-Clause-NetBSD" = "bsd2";
+    "GFDL-1.1" = "fdl11Only";
+    "GFDL-1.2" = "fdl12Only";
+    "GFDL-1.3" = "fdl13Only";
+    "GPL-1.0" = "gpl1Only";
+    "GPL-1.0+" = "gpl1Plus";
+    "GPL-2.0" = "gpl2Only";
+    "GPL-2.0+" = "gpl2Plus";
+    "GPL-3.0" = "gpl3Only";
+    "GPL-3.0+" = "gpl3Plus";
+    "LGPL-2.0" = "lgpl2Only";
+    "LGPL-2.0+" = "lgpl2Plus";
+    "LGPL-2.1" = "lgpl21Only";
+    "LGPL-2.1+" = "lgpl21Plus";
+    "LGPL-3.0" = "lgpl3Only";
+    "LGPL-3.0+" = "lgpl3Plus";
+  };
+
+  lints = {
+    "deprecated licenses" = intersectLists
+      (attrNames licenseMap)
+      (attrNames deprecatedAliases);
+
+    "invalid aliases" = attrNames (filterAttrs
+      (k: v: licenses.${v}.deprecated or true)
+      deprecatedAliases);
+  };
+
+  lint = flip pipe
+    (flip mapAttrsToList lints (k: v:
+      if v == [ ] then
+        id
+      else
+        warn "${k}: ${concatStringsSep ", " v}"));
+
+  arms = lint (concatStringsSep "\n        "
+    (mapAttrsToList
+      (k: v: ''"${k}" => Some("${v}"),'')
+      (deprecatedAliases // licenseMap)));
+in
+
+writeText "get-nix-license.rs" ''
+  pub fn get_nix_license(license: &str) -> Option<&'static str> {
+      match license {
+          ${arms}
+          _ => None,
+      }
+  }
+''
diff --git a/pkgs/tools/nix/nix-init/license.nix b/pkgs/tools/nix/nix-init/license.nix
deleted file mode 100644
index 0a1ad4fce122..000000000000
--- a/pkgs/tools/nix/nix-init/license.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-# vendored from src/licenses.nix
-
-{ lib, writeText }:
-
-let
-  inherit (lib)
-    concatMapAttrs
-    filterAttrs
-    flip
-    id
-    intersectLists
-    licenses
-    mapAttrsToList
-    optionalAttrs
-    pipe
-    warn
-    attrNames
-    concatStringsSep
-    length
-    ;
-
-  licenseMap = flip concatMapAttrs licenses
-    (k: v: optionalAttrs (v ? spdxId && !v.deprecated) { ${v.spdxId} = k; });
-
-  deprecatedAliases = {
-    "AGPL-3.0" = "agpl3Only";
-    "BSD-2-Clause-FreeBSD" = "bsd2WithViews";
-    "BSD-2-Clause-NetBSD" = "bsd2";
-    "GFDL-1.1" = "fdl11Only";
-    "GFDL-1.2" = "fdl12Only";
-    "GFDL-1.3" = "fdl13Only";
-    "GPL-1.0" = "gpl1Only";
-    "GPL-1.0+" = "gpl1Plus";
-    "GPL-2.0" = "gpl2Only";
-    "GPL-2.0+" = "gpl2Plus";
-    "GPL-3.0" = "gpl3Only";
-    "GPL-3.0+" = "gpl3Plus";
-    "LGPL-2.0" = "lgpl2Only";
-    "LGPL-2.0+" = "lgpl2Plus";
-    "LGPL-2.1" = "lgpl21Only";
-    "LGPL-2.1+" = "lgpl21Plus";
-    "LGPL-3.0" = "lgpl3Only";
-    "LGPL-3.0+" = "lgpl3Plus";
-  };
-
-  lints = {
-    "deprecated licenses" = intersectLists
-      (attrNames licenseMap)
-      (attrNames deprecatedAliases);
-
-    "invalid aliases" = attrNames (filterAttrs
-      (k: v: licenses.${v}.deprecated or true)
-      deprecatedAliases);
-  };
-
-  lint = flip pipe
-    (flip mapAttrsToList lints (k: v:
-      if v == [ ] then
-        id
-      else
-        warn "${k}: ${concatStringsSep ", " v}"));
-
-  inserts = lint (mapAttrsToList
-    (k: v: ''  xs.insert("${k}", "${v}");'')
-    (deprecatedAliases // licenseMap));
-in
-
-writeText "license.rs" ''
-  fn get_nix_licenses() -> rustc_hash::FxHashMap<&'static str, &'static str> {
-      let mut xs = std::collections::HashMap::with_capacity_and_hasher(
-          ${toString (length inserts)},
-          Default::default(),
-      );
-      ${concatStringsSep "\n    " inserts}
-      xs
-  }
-''
