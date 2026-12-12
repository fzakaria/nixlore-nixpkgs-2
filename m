From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] treesheets: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:12:55 +0000
Message-ID: <601585.patch.b8350728140f@nixpkgs.nixlore.dev>
In-Reply-To: <601585@nixpkgs.nixlore.dev>
References: <601585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601585/commits/b8350728140f7abb87b7a5576d1c9d5bd5774036
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treesheets/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tr/treesheets/package.nix b/pkgs/by-name/tr/treesheets/package.nix
index 06dd3e81be74..60fa9d2193da 100644
--- a/pkgs/by-name/tr/treesheets/package.nix
+++ b/pkgs/by-name/tr/treesheets/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sGRLFvUfVlev5o6zlArPiY18io9qMs2wcW6pL1OJln4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -32,6 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     wxwidgets_3_2
   ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "wxWidgets_CONFIG_EXECUTABLE" (
+      lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"
+    ))
+  ];
+
   env.NIX_CFLAGS_COMPILE = "-DPACKAGE_VERSION=\"${
     builtins.replaceStrings [ "unstable-" ] [ "" ] finalAttrs.version
   }\"";
