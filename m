From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3.pkgs.blosc2: fix build dependency constraints
Date: Tue, 01 Aug 2023 09:33:28 +0000
Message-ID: <246529.patch.a5af853a6e9b@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/a5af853a6e9b5abadc8348f2f2e9d5bb3080e9a2
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blosc2/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index 87f23b04dcf0..4d4618fccffd 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -8,6 +8,7 @@
 , cython
 , cmake
 , ninja
+, wheel
 
 # propagates
 , msgpack
@@ -35,7 +36,14 @@ buildPythonPackage rec {
     hash = "sha256-nbPMLkTye0/Q05ubE35LssN677sUIQErPTxjAtSuGgI=";
   };
 
+  # 1. We can use numpy directly instead of oldest-supported-numpy.
+  # 2. The build doesn't need the ninja or cmake PyPI packages.
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'oldest-supported-numpy' 'numpy' \
+      --replace '"ninja", ' "" \
+      --replace '"cmake", ' ""
+
     substituteInPlace requirements-runtime.txt \
       --replace "pytest" ""
   '';
@@ -47,6 +55,7 @@ buildPythonPackage rec {
     numpy
     scikit-build
     setuptools
+    wheel
   ];
 
   dontUseCmakeConfigure = true;
