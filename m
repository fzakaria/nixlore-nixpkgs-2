From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] foomatic-filters: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:25 +0000
Message-ID: <601557.patch.486196d43041@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/486196d430411238efcf62dcf7f8ec79bceea120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foomatic-filters/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fo/foomatic-filters/package.nix b/pkgs/by-name/fo/foomatic-filters/package.nix
index 3a3eca5773a0..f2ea2605f425 100644
--- a/pkgs/by-name/fo/foomatic-filters/package.nix
+++ b/pkgs/by-name/fo/foomatic-filters/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ouLlPlAlceiO65AQxFoNVGcfFXB+4QT1ycIrWep6M+M=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     perl
@@ -44,6 +47,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /bin/bash ${stdenv.shell}
   '';
 
+  configureFlags = [
+    # Shebang of beh
+    "ac_cv_path_PERL=${lib.getExe perl}"
+    # Configure needs at least one text to PostScript converter
+    "ac_cv_path_ENSCRIPT=${lib.getExe enscript}"
+    # Backend directory in beh, otherwise read from cups-config in PATH
+    "CUPS_SERVERBIN=${cups}/lib/cups"
+  ];
+
   # Workaround build failure on -fno-common toolchains like upstream
   # gcc-10. Otherwise build fails as:
   #   ld: foomatic_rip-options.o:/build/foomatic-filters-4.0.17/options.c:49: multiple definition of
