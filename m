From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] emacsPackages.apheleia: 2021-05-23 -> 0.0.0+unstable=2021-08-08
Date: Fri, 10 Sep 2021 04:13:57 +0000
Message-ID: <137248.patch.c494e01759b0@nixpkgs.nixlore.dev>
In-Reply-To: <137248@nixpkgs.nixlore.dev>
References: <137248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137248/commits/c494e01759b02cf337b330adf8b42c895fbf7ed9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/apheleia/default.nix | 28 +++++++++++--------
 .../emacs/elisp-packages/manual-packages.nix  |  2 ++
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix b/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix
index 658a18c05867..a5f06efa33cc 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/apheleia/default.nix
@@ -1,17 +1,23 @@
-{ stdenv, fetchFromGitHub, emacs, lib }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, emacs
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "apheleia";
-  version = "2021-05-23";
+  version = "0.0.0+unstable=2021-08-08";
 
   src = fetchFromGitHub {
     owner = "raxod502";
-    repo = "apheleia";
-    rev = "f865c165dac606187a66b2b25a57d5099b452120";
-    sha256 = "sha256-n37jJsNOGhSjUtQysG3NVIjjayhbOa52iTXBc8SyKXE=";
+    repo = pname;
+    rev = "8e022c67fea4248f831c678b31c19646cbcbbf6f";
+    hash = "sha256-Put/BBQ7V423C18UIVfaM17T+TDWtAxRZi7WI8doPJw=";
   };
 
-  buildInputs = [ emacs ];
+  buildInputs = [
+    emacs
+  ];
 
   buildPhase = ''
     runHook preBuild
@@ -26,11 +32,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = {
-    description = "Reformat buffer stably";
+  meta = with lib; {
     homepage = "https://github.com/raxod502/apheleia";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ leungbk ];
+    description = "Asynchronous buffer reformat";
+    license = licenses.mit;
+    maintainers = with maintainers; [ AndersonTorres leungbk ];
     platforms = emacs.meta.platforms;
   };
 }
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 1140eb42c9c8..690b5da49b2e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -260,6 +260,8 @@
 
   # Packages made the classical callPackage way
 
+  apheleia = callPackage ./apheleia { };
+
   ebuild-mode = callPackage ./ebuild-mode { };
 
   emacspeak = callPackage ./emacspeak { };
