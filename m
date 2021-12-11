From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3.pkgs.colorlog: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:54 +0000
Message-ID: <150251.patch.2ebd6ca7e5fd@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/2ebd6ca7e5fd20b0ceca2238318dd30ea860a422
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/colorlog/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/colorlog/default.nix b/pkgs/development/python-modules/colorlog/default.nix
index 690a54813f41..b846bcf0b41f 100644
--- a/pkgs/development/python-modules/colorlog/default.nix
+++ b/pkgs/development/python-modules/colorlog/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytestCheckHook
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "colorlog";
   version = "6.6.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-NE9zIEAJ5Mg8W2vrALPEXccPza48gNuRngpBcdAG/eg=";
+  src = fetchFromGitHub {
+     owner = "borntyping";
+     repo = "python-colorlog";
+     rev = "v6.6.0";
+     sha256 = "0sfs2alhhnjmxzgbqdhbh1ylykdcj9vkm7rs6i7xymsgpf26qinb";
   };
 
   checkInputs = [ pytestCheckHook ];
