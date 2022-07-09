From: "Konstantin Alekseev" <mail@kalekseev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uvloop: fix linux build
Date: Sat, 09 Jul 2022 08:38:49 +0000
Message-ID: <180825.patch.8886f798329e@nixpkgs.nixlore.dev>
In-Reply-To: <180825@nixpkgs.nixlore.dev>
References: <180825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180825/commits/8886f798329eb16fbc5190697b8e17b35cc08e2a
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvloop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index d89a26da9719..c3b637da0670 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -68,11 +68,11 @@ buildPythonPackage rec {
     # Work around "OSError: AF_UNIX path too long"
     # https://github.com/MagicStack/uvloop/issues/463
     export TMPDIR="/tmp"
+  '' + ''
     # pyopenssl is not well supported by upstream
     # https://github.com/NixOS/nixpkgs/issues/175875
     substituteInPlace tests/test_tcp.py \
       --replace "from OpenSSL import SSL as openssl_ssl" ""
-  '' + ''
     # force using installed/compiled uvloop vs source by moving tests to temp dir
     export TEST_DIR=$(mktemp -d)
     cp -r tests $TEST_DIR
