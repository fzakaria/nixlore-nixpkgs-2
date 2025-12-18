From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lxgw-wenkai: remove to be replaced by lxgw-fonts.wenkai-full
Date: Thu, 18 Dec 2025 03:55:25 +0000
Message-ID: <471872.patch.815adddfc613@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872/commits/815adddfc613806df5023aae65520df676a44f9e
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-wenkai/package.nix | 26 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lxgw-wenkai/package.nix

diff --git a/pkgs/by-name/lx/lxgw-wenkai/package.nix b/pkgs/by-name/lx/lxgw-wenkai/package.nix
deleted file mode 100644
index 1ebf4e9b64f9..000000000000
--- a/pkgs/by-name/lx/lxgw-wenkai/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  installFonts,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "lxgw-wenkai";
-  version = "1.530";
-
-  src = fetchurl {
-    url = "https://github.com/lxgw/LxgwWenKai/releases/download/v${version}/lxgw-wenkai-v${version}.tar.gz";
-    hash = "sha256-ojw3MPIaP+kYgc0oLrFdzeraF8ZXGNvGmw0mHKfB4QM=";
-  };
-
-  nativeBuildInputs = [ installFonts ];
-
-  meta = {
-    homepage = "https://lxgw.github.io/";
-    description = "Open-source Chinese font derived from Fontworks' Klee One";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ryanccn ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ccb0372d5cca..7b4ef04c7e3d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1830,6 +1830,7 @@ mapAliases {
   lxde.lxtask = throw "'lxtask' has been moved to top-level. Use 'lxtask' directly"; # Added 2025-08-31
   lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   lxgw-neoxihei = warnAlias "'lxgw-neoxihei' has been renamed to/replaced by 'lxgw-fonts.neoxihei'" lxgw-fonts.neoxihei; # Added 2026-02-14
+  lxgw-wenkai = warnAlias "'lxgw-wenkai' has been renamed to/replaced by 'lxgw-fonts.wenkai-full'" lxgw-fonts.wenkai-full; # Added 2026-02-14
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   m2r = throw "'m2r' has been removed because it was marked broken for a long time."; # Added 2026-05-27
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
