From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: fix test suite while avoiding libxcrypt-legacy
Date: Sat, 01 Apr 2023 10:54:13 +0000
Message-ID: <224194.patch.ea28c33db1e2@nixpkgs.nixlore.dev>
In-Reply-To: <224194@nixpkgs.nixlore.dev>
References: <224194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224194/commits/ea28c33db1e27375c1e6fd93ac795027684bd039
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mailutils/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
index 4eb1a4738322..dbed36cb74c2 100644
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -44,6 +44,18 @@ stdenv.mkDerivation rec {
            -e 's/chmod [24]755/chmod 0755/' \
       */Makefile{.in,.am}
     sed -i 's:/usr/lib/mysql:${libmysqlclient}/lib/mysql:' configure.ac
+
+    # libxcrypt does not support DES hashes anymore, so replace the DES hash for
+    # the test password 'guessme' needed for the test suite with a SHA512 hash.
+    # The test suite does some automatic copying and variable substitution, so to
+    # avoid issues with the dollar signs at the start of the hash we let the
+    # substitution do its work.
+    substituteInPlace testsuite/etc/passwd.in \
+      --replace 'abld/G2Q2Le2w'  '$MU_GUESSME_PASSWORD_HASH'
+
+    # Hash generated via `nix run nixpkgs#openssl -- passwd -6 guessme`
+    sed -i '42i set MU_GUESSME_PASSWORD_HASH {$6$mZ27mnSqzVkPjKlH$nohlP.90RI2lQW81F5CHb7jwmj7x6yDX6/LhLL1ycRJeIjfA0ojMWZ7vaB.XauhNOHx8P5b08Gs4z6pHvg33t/}' \
+      testsuite/lib/mailutils.exp
   '';
 
   nativeBuildInputs = [
