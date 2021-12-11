From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3.pkgs.ddt: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:19 +0000
Message-ID: <150251.patch.4ae69ed2ee4a@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/4ae69ed2ee4acf4931a6f673ea66adb5bf5f65ef
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/ddt/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ddt/default.nix b/pkgs/development/python-modules/ddt/default.nix
index bc5964c73769..56688692fe22 100644
--- a/pkgs/development/python-modules/ddt/default.nix
+++ b/pkgs/development/python-modules/ddt/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , six, pyyaml, mock
 , pytestCheckHook
 , enum34
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   pname = "ddt";
   version = "1.4.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "8de39a69730442dc835e4d33f9d2e33043ff91151c8d18086959ee556febb9f8";
+  src = fetchFromGitHub {
+     owner = "txels";
+     repo = "ddt";
+     rev = "1.4.4";
+     sha256 = "1n0xyvwyfqalyz5jvpg0yd7dfi753in4707vpcxxjjjanmskksxb";
   };
 
   checkInputs = [ six pyyaml mock pytestCheckHook ];
