From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] https://github.com/NixOS/nixpkgs/pull/208685#pullrequestreview-1245857202
Date: Thu, 12 Jan 2023 19:47:28 +0000
Message-ID: <210416.patch.3dade01c4ab8@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/3dade01c4ab819ada56310cdf4567986662e157d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 42aca54e9332..2f847b7956cf 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
       name = "${finalAttrs.pname}-${finalAttrs.version}-update";
       shellHook = ''
         echo 'rec {'
-        echo '  BASEDIR="$NIX_BUILD_TOP";'
+        echo '  BASEDIR = "$NIX_BUILD_TOP";'
         make --dry-run --print-data-base -f ${finalAttrs.src}/Makefile download \
           | egrep    '^[A-Z]+_(VER|URL|SUM|DIR) = ' \
           | sed 's_\([^ ]*\) = \(.*\)_\1 = "\2\";_' \
