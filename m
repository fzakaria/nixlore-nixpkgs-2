From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.bsuite: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:23 +0000
Message-ID: <257527.patch.fa579293d0c5@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/fa579293d0c5b2c235c48701b8cbcb45b952bcc1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsuite/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index e039bf0fa07f..597e46f85bd6 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -11,11 +11,13 @@
 , dm-env
 , plotnine
 , scikit-image
+, six
 , dm-tree
 , patsy
 , tensorflow-probability
 , dm-haiku
 , statsmodels
+, numpy
 , mizani
 , trfl
 , optax
@@ -34,19 +36,21 @@ let bsuite = buildPythonPackage rec {
     hash = "sha256-ak9McvXl7Nz5toUaPaRaJek9lurxiQiIW209GnZEjX0=";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     absl-py
     dm-env
     dm-tree
     frozendict
     gym
     matplotlib
+    numpy
     mizani
     pandas
     patsy
     plotnine
     scikit-image
     scipy
+    six
     statsmodels
     termcolor
   ];
