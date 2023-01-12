From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] https://github.com/NixOS/nixpkgs/pull/208685#pullrequestreview-1245860509
Date: Thu, 12 Jan 2023 19:47:36 +0000
Message-ID: <210416.patch.c69df126292f@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/c69df126292fa96ec6151f6734fdf7664bd4005b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index a40ca4601762..ba037ad25da8 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       extraHashes = "";
       shellHook = ''
         echo 'rec {'
-        echo '  BASEDIR = "$NIX_BUILD_TOP";'
+        echo '  BASEDIR = ".";'
         make --dry-run --print-data-base -f ${finalAttrs.src}/Makefile download \
           | egrep    '^[A-Z]+_(VER|URL|SUM|DIR) = ' \
           | sed 's_\([^ ]*\) = \(.*\)_  \1 = "\2\";_' \
