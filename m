From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] https://github.com/NixOS/nixpkgs/pull/208685#pullrequestreview-1245857891
Date: Thu, 12 Jan 2023 19:47:29 +0000
Message-ID: <210416.patch.84353769ab75@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/84353769ab75dee284c176a46c9b9bdba1770335
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 2f847b7956cf..02f75dea2446 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
         echo '  BASEDIR = "$NIX_BUILD_TOP";'
         make --dry-run --print-data-base -f ${finalAttrs.src}/Makefile download \
           | egrep    '^[A-Z]+_(VER|URL|SUM|DIR) = ' \
-          | sed 's_\([^ ]*\) = \(.*\)_\1 = "\2\";_' \
+          | sed 's_\([^ ]*\) = \(.*\)_  \1 = "\2\";_' \
           | tr \( \{ \
           | tr \) \}
       ''
