From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3.pkgs.base58: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:04:58 +0000
Message-ID: <150251.patch.3753e0fbbce3@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/3753e0fbbce3b19a93cbf258cc8afd5a67055ac9
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/base58/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
index 6fe7a111b5d4..de61de2c8747 100644
--- a/pkgs/development/python-modules/base58/default.nix
+++ b/pkgs/development/python-modules/base58/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pyhamcrest
 , pytest-benchmark
 , pytestCheckHook
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   version = "2.1.1";
   disabled = pythonOlder "3.5";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c5d0cb3f5b6e81e8e35da5754388ddcc6d0d14b6c6a132cb93d69ed580a7278c";
+  src = fetchFromGitHub {
+     owner = "keis";
+     repo = "base58";
+     rev = "v2.1.1";
+     sha256 = "0mi9m7wmp93qzv0n92r1qi0yskj2vr0ffh0wpl0r4x6krfvyy7xm";
   };
 
   checkInputs = [
