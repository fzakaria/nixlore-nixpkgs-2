From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3.pkgs.bespon: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:03 +0000
Message-ID: <150251.patch.7834e8b620e3@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/7834e8b620e3dd9b4b8ead23080a03255d0b928d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bespon/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bespon/default.nix b/pkgs/development/python-modules/bespon/default.nix
index da6820ef6ecc..7a02fea18ac8 100644
--- a/pkgs/development/python-modules/bespon/default.nix
+++ b/pkgs/development/python-modules/bespon/default.nix
@@ -1,15 +1,17 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 }:
 
 buildPythonPackage rec {
   version = "0.6.0";
   pname = "BespON";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "2f2bda67fea8ee95c8aa7e885835ab88bdbfa392a94077ce1c9d29017420ce7a";
+  src = fetchFromGitHub {
+     owner = "gpoore";
+     repo = "bespon_py";
+     rev = "v0.6.0";
+     sha256 = "0x1ifklhh88fa6i693zgpb63646jxsyhj4j64lrvarckrb31wk23";
   };
 
   propagatedBuildInputs = [ ];
