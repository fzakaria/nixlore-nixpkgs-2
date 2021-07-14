From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.mypy: disable mypyc for >v0.900
Date: Wed, 14 Jul 2021 12:56:06 +0000
Message-ID: <130173.patch.e7d109753a47@nixpkgs.nixlore.dev>
In-Reply-To: <130173@nixpkgs.nixlore.dev>
References: <130173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173/commits/e7d109753a4784b26b1d5f5fed61c0c8ad279c76
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index dbbcb30ffcec..a44a8cbcd842 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -29,8 +29,11 @@ buildPythonPackage rec {
 
   # Compile mypy with mypyc, which makes mypy about 4 times faster. The compiled
   # version is also the default in the wheels on Pypi that include binaries.
-  # is64bit: unfortunately the build would exhaust all possible memory on i686-linux.
-  MYPY_USE_MYPYC = stdenv.buildPlatform.is64bit;
+  MYPY_USE_MYPYC =
+    # is64bit: unfortunately the build would exhaust all possible memory on i686-linux.
+    stdenv.buildPlatform.is64bit
+    # Derivation fails to build since v0.900 if mypyc is enabled.
+    && lib.strings.versionOlder version "0.900";
 
   meta = with lib; {
     description = "Optional static typing for Python";
