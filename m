From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quartz-wm: --enable-xplugin-dock-support
Date: Wed, 21 Dec 2022 21:54:45 +0000
Message-ID: <207149.patch.494f5ba95146@nixpkgs.nixlore.dev>
In-Reply-To: <207149@nixpkgs.nixlore.dev>
References: <207149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207149/commits/494f5ba9514658ebb36eb4ba461a4fb723ea94c3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to avoid using a proprietary binary, which doesn't
even exist for aarch64.
---
 pkgs/servers/x11/quartz-wm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
index 2d132b389be6..3cf65e990795 100644
--- a/pkgs/servers/x11/quartz-wm/default.nix
+++ b/pkgs/servers/x11/quartz-wm/default.nix
@@ -12,6 +12,7 @@ in stdenv.mkDerivation {
     ./no_title_crash.patch
     ./extern-patch.patch
   ];
+  configureFlags = [ "--enable-xplugin-dock-support" ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     xorg.libXinerama
