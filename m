From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-cosmopolitan: unbreak
Date: Wed, 15 Jun 2022 10:26:46 +0000
Message-ID: <177744.patch.e618dea8a3ae@nixpkgs.nixlore.dev>
In-Reply-To: <177744@nixpkgs.nixlore.dev>
References: <177744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177744/commits/e618dea8a3ae757a4f6b31c820fd409f35d88153
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python-cosmopolitan/default.nix     |  4 ----
 .../interpreters/python-cosmopolitan/ioctl.patch     | 12 ------------
 2 files changed, 16 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python-cosmopolitan/ioctl.patch

diff --git a/pkgs/development/interpreters/python-cosmopolitan/default.nix b/pkgs/development/interpreters/python-cosmopolitan/default.nix
index 14459a24aac2..a2a512b9cdf0 100644
--- a/pkgs/development/interpreters/python-cosmopolitan/default.nix
+++ b/pkgs/development/interpreters/python-cosmopolitan/default.nix
@@ -6,10 +6,6 @@ stdenv.mkDerivation rec {
 
   src = cosmopolitan.dist;
 
-  patches = [
-    ./ioctl.patch        # required /dev/tty
-  ];
-
   nativeBuildInputs = [ bintools-unwrapped unzip ];
 
   # slashes are significant because upstream uses o/$(MODE)/foo.o
diff --git a/pkgs/development/interpreters/python-cosmopolitan/ioctl.patch b/pkgs/development/interpreters/python-cosmopolitan/ioctl.patch
deleted file mode 100644
index e6e7eb4fc7b0..000000000000
--- a/pkgs/development/interpreters/python-cosmopolitan/ioctl.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/third_party/python/python.mk b/third_party/python/python.mk
-index f18c15060..b17455bca 100644
---- a/third_party/python/python.mk
-+++ b/third_party/python/python.mk
-@@ -1818,7 +1818,6 @@ THIRD_PARTY_PYTHON_PYTEST_PYMAINS =						\
- 	third_party/python/Lib/test/test_int_literal.py				\
- 	third_party/python/Lib/test/test_bisect.py				\
- 	third_party/python/Lib/test/test_pyexpat.py				\
--	third_party/python/Lib/test/test_ioctl.py				\
- 	third_party/python/Lib/test/test_getopt.py				\
- 	third_party/python/Lib/test/test_sort.py				\
- 	third_party/python/Lib/test/test_slice.py				\
