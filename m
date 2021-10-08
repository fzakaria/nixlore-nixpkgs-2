From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] avogadro2: initialise a translation repo
Date: Fri, 08 Oct 2021 12:28:48 +0000
Message-ID: <140975.patch.aa02e7f8280f@nixpkgs.nixlore.dev>
In-Reply-To: <140975@nixpkgs.nixlore.dev>
References: <140975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140975/commits/aa02e7f8280f93199e2adb6d36a8fa5f3163bca0
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/avogadro2/default.nix        | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/avogadro2/default.nix b/pkgs/applications/science/chemistry/avogadro2/default.nix
index 6cf599030f9c..6931c8621c96 100644
--- a/pkgs/applications/science/chemistry/avogadro2/default.nix
+++ b/pkgs/applications/science/chemistry/avogadro2/default.nix
@@ -2,7 +2,15 @@
 , openbabel, qttools, wrapQtAppsHook
 }:
 
-stdenv.mkDerivation rec {
+let
+  avogadroI18N = fetchFromGitHub {
+    owner = "OpenChemistry";
+    repo = "avogadro-i18n";
+    rev = "3b8a86cc37e988b043d1503d2f11068389b0aca3";
+    sha256 = "9wLY7/EJyIZYnlUAMsViCwD5kGc1vCNbk8vUhb90LMQ=";
+  };
+
+in stdenv.mkDerivation rec {
   pname = "avogadro2";
   version = "1.95.1";
 
@@ -13,6 +21,10 @@ stdenv.mkDerivation rec {
     sha256 = "9GnsxQsMuik6CPDmJbJPF0/+LXbZHf/JLevpSsMEoP0=";
   };
 
+  postUnpack = ''
+    cp -r ${avogadroI18N} avogadro-i18n
+  '';
+
   nativeBuildInputs = [ cmake wrapQtAppsHook ];
 
   buildInputs = [
