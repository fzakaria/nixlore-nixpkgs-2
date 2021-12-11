From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3.pkgs.cached-property: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:28 +0000
Message-ID: <150251.patch.b3101b60c579@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/b3101b60c5796c7c984ac6d5c2be07e3f5d4e92c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/cached-property/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cached-property/default.nix b/pkgs/development/python-modules/cached-property/default.nix
index 72bf870c37b5..f56722a516c3 100644
--- a/pkgs/development/python-modules/cached-property/default.nix
+++ b/pkgs/development/python-modules/cached-property/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytestCheckHook
 , freezegun
 }:
@@ -9,9 +9,11 @@ buildPythonPackage rec {
   pname = "cached-property";
   version = "1.5.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "9fa5755838eecbb2d234c3aa390bd80fbd3ac6b6869109bfc1b499f7bd89a130";
+  src = fetchFromGitHub {
+     owner = "pydanny";
+     repo = "cached-property";
+     rev = "1.5.2";
+     sha256 = "0fw36p0wjq6najlyd69sjbxq8c6c6k02jhz01ndxs593l4akqqhc";
   };
 
   checkInputs = [ pytestCheckHook freezegun ];
