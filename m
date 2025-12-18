From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lxgw-wenkai-screen: remove to be replaced by lxgw-fonts.wenkai-screen
Date: Thu, 18 Dec 2025 03:55:26 +0000
Message-ID: <471872.patch.a840e14b6b6e@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872/commits/a840e14b6b6eddf880d2c40cc68db68f8f7a0123
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/lx/lxgw-wenkai-screen/package.nix | 31 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lxgw-wenkai-screen/package.nix

diff --git a/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix b/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix
deleted file mode 100644
index 535d1c41f859..000000000000
--- a/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  lib,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "lxgw-wenkai-screen";
-  version = "1.530";
-
-  src = fetchurl {
-    url = "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v${finalAttrs.version}/LXGWWenKaiScreen.ttf";
-    hash = "sha256-q9EzZBY+PNhDcrMz8v3O6e+4SGNGaPHAzleI3NBZ7mE=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 "$src" "$out/share/fonts/truetype/LXGWWenKaiScreen.ttf"
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "LXGW WenKai font optimized for screen reading";
-    homepage = "https://github.com/lxgw/LxgwWenKai-Screen";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ lebensterben ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7b4ef04c7e3d..ef9c27aa0898 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1831,6 +1831,7 @@ mapAliases {
   lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   lxgw-neoxihei = warnAlias "'lxgw-neoxihei' has been renamed to/replaced by 'lxgw-fonts.neoxihei'" lxgw-fonts.neoxihei; # Added 2026-02-14
   lxgw-wenkai = warnAlias "'lxgw-wenkai' has been renamed to/replaced by 'lxgw-fonts.wenkai-full'" lxgw-fonts.wenkai-full; # Added 2026-02-14
+  lxgw-wenkai-screen = warnAlias "'lxgw-wenkai-screen' has been renamed to/replaced by 'lxgw-fonts.wenkai-screen'" lxgw-fonts.wenkai-screen; # Added 2026-02-14
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   m2r = throw "'m2r' has been removed because it was marked broken for a long time."; # Added 2026-05-27
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
