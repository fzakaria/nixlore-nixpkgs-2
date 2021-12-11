From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3.pkgs.billiard: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:07 +0000
Message-ID: <150251.patch.b98fe48a16c2@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/b98fe48a16c235412e523a4214a8e393aa28ff58
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/billiard/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/billiard/default.nix b/pkgs/development/python-modules/billiard/default.nix
index 79aca1e4a99f..02a2860dd371 100644
--- a/pkgs/development/python-modules/billiard/default.nix
+++ b/pkgs/development/python-modules/billiard/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , isPyPy
 , pytestCheckHook
 , case
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   version = "3.6.4.0";
   disabled = isPyPy;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0ismj2p8c66ykpss94rs0bfra5agxxmljz8r3gaq79r8valfb799";
+  src = fetchFromGitHub {
+     owner = "celery";
+     repo = "billiard";
+     rev = "v3.6.4.0";
+     sha256 = "1wg9sg8kcvhhqliq5dpgslcfw4xah67yjnrrz69lmk70lc32jkib";
   };
 
   checkInputs = [
