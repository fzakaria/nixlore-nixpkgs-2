From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xmonadctl: Add runHooks and supported platforms
Date: Mon, 11 Jul 2022 21:11:30 +0000
Message-ID: <181163.patch.2ae2e9500d12@nixpkgs.nixlore.dev>
In-Reply-To: <181163@nixpkgs.nixlore.dev>
References: <181163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181163/commits/2ae2e9500d1206c988bee22a8b369e04c3e81ea8
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/xmonad/xmonadctl.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/window-managers/xmonad/xmonadctl.nix b/pkgs/applications/window-managers/xmonad/xmonadctl.nix
index 12b6805f7e00..da1e414d8416 100644
--- a/pkgs/applications/window-managers/xmonad/xmonadctl.nix
+++ b/pkgs/applications/window-managers/xmonad/xmonadctl.nix
@@ -13,12 +13,15 @@ in stdenv.mkDerivation rec {
   };
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     ${xmonadctlEnv}/bin/ghc -o $out/bin/xmonadctl \
       --make scripts/xmonadctl.hs
+    runHook postInstall
   '';
 
   meta = with lib; {
+    platforms = platforms.unix;
     description = "Send commands to a running instance of xmonad";
     homepage = "https://github.com/xmonad/xmonad-contrib";
     license = licenses.bsd3;
