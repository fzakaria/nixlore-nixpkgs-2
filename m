From: "Simon Chatterjee" <code@chatts.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: uvloop: fix build on all platforms
Date: Thu, 25 Jun 2020 12:25:03 +0000
Message-ID: <91488.patch.5e9589e9553d@nixpkgs.nixlore.dev>
In-Reply-To: <91488@nixpkgs.nixlore.dev>
References: <91488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91488/commits/5e9589e9553d84dc0322f03466c98d3d4bc20242
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work around https://github.com/MagicStack/uvloop/issues/330
---
 pkgs/development/python-modules/uvloop/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 424f4d08fe0d..0dd5a4c21a26 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -58,10 +58,13 @@ buildPythonPackage rec {
     export TEST_DIR=$(mktemp -d)
     cp -r tests $TEST_DIR
     pushd $TEST_DIR
+    # Drop failing test due to missing .flake8 file in 0.14.0
+    rm tests/test_sourcecode.py
   '' + lib.optionalString stdenv.isDarwin ''
-    # Some tests fail on Darwin
-    rm tests/test_[stu]*.py
+    # Some other tests fail on Darwin
+    rm tests/test_sockets.py tests/test_u*.py
   '';
+
   postCheck = ''
     popd
   '';
