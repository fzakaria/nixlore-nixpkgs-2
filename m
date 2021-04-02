From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beancount_docverif: add build dependency
Date: Fri, 02 Apr 2021 09:28:13 +0000
Message-ID: <118301.patch.3c1e706beecf@nixpkgs.nixlore.dev>
In-Reply-To: <118301@nixpkgs.nixlore.dev>
References: <118301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118301/commits/3c1e706beecf0e82d5d7a94610cf1590956f7092
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 .../python-modules/beancount_docverif/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/beancount_docverif/default.nix b/pkgs/development/python-modules/beancount_docverif/default.nix
index 0067716b6265..44ebb5d94f01 100644
--- a/pkgs/development/python-modules/beancount_docverif/default.nix
+++ b/pkgs/development/python-modules/beancount_docverif/default.nix
@@ -1,4 +1,5 @@
 { lib, buildPythonPackage, fetchPypi, isPy3k
+, setuptools-scm
 , beancount
 , pytest, sh
 }:
@@ -14,6 +15,10 @@ buildPythonPackage rec {
     sha256 = "1kjc0axrxpvm828lqq5m2ikq0ls8xksbmm7312zw867gdx56x5aj";
   };
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     beancount
   ];
