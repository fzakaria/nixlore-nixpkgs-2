From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-supergenpass: use resholvePackage
Date: Sat, 29 Jan 2022 05:32:45 +0000
Message-ID: <157236.patch.b721aee2729e@nixpkgs.nixlore.dev>
In-Reply-To: <157236@nixpkgs.nixlore.dev>
References: <157236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157236/commits/b721aee2729e2cea8930f1984532baab1f890ba9
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/bash-supergenpass/default.nix    | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/bash-supergenpass/default.nix b/pkgs/tools/security/bash-supergenpass/default.nix
index ba80734e5cf8..396448a0a6ce 100644
--- a/pkgs/tools/security/bash-supergenpass/default.nix
+++ b/pkgs/tools/security/bash-supergenpass/default.nix
@@ -1,17 +1,17 @@
-{ lib, stdenv
+{ lib
+, resholve
 , fetchFromGitHub
 , unstableGitUpdater
-, makeWrapper
+, bash
 , openssl
 , coreutils
-, gnugrep }:
+, gnugrep
+}:
 
-stdenv.mkDerivation {
+resholve.mkDerivation {
   pname = "bash-supergenpass";
   version = "unstable-2020-02-03";
 
-  nativeBuildInputs = [ makeWrapper ];
-
   src = fetchFromGitHub {
     owner = "lanzz";
     repo = "bash-supergenpass";
@@ -21,9 +21,20 @@ stdenv.mkDerivation {
 
   installPhase = ''
     install -m755 -D supergenpass.sh "$out/bin/supergenpass"
-    wrapProgram "$out/bin/supergenpass" --prefix PATH : "${lib.makeBinPath [ openssl coreutils gnugrep ]}"
   '';
 
+  solutions = {
+    default = {
+      scripts = [ "bin/supergenpass" ];
+      interpreter = "${bash}/bin/bash";
+      inputs = [
+        coreutils
+        openssl
+        gnugrep
+      ];
+    };
+  };
+
   passthru.updateScript = unstableGitUpdater {
     url = "https://github.com/lanzz/bash-supergenpass.git";
   };
