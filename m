From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3.pkgs.configshell: 1.1.29 -> 1.1.30
Date: Tue, 30 May 2023 12:46:03 +0000
Message-ID: <234997.patch.100b59a997e5@nixpkgs.nixlore.dev>
In-Reply-To: <234997@nixpkgs.nixlore.dev>
References: <234997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234997/commits/100b59a997e5f30b920dab3f7eceea186b4d384f
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/configshell/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/configshell/default.nix b/pkgs/development/python-modules/configshell/default.nix
index 2cd66636b016..40ea4fd7be75 100644
--- a/pkgs/development/python-modules/configshell/default.nix
+++ b/pkgs/development/python-modules/configshell/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "configshell";
-  version = "1.1.29";
+  version = "1.1.30";
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "${pname}-fb";
     rev = "v${version}";
-    sha256 = "0mjj3c9335sph8rhwww7j4zvhyk896fbmx887vibm89w3jpvjjr9";
+    hash = "sha256-7iWmYVCodwncoPdpw85zrNsZSEq+ume412lyiiJqRPc=";
   };
 
   propagatedBuildInputs = [
@@ -23,11 +23,6 @@ buildPythonPackage rec {
     urwid
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "pyparsing >=2.0.2,<3.0" "pyparsing >=2.0.2"
-  '';
-
   # Module has no tests
   doCheck = false;
 
