From: "Jona Enzinger" <jona_enzinger@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] microsoft-edge: fix hardware acceleration
Date: Tue, 16 Aug 2022 15:16:01 +0000
Message-ID: <186981.patch.6f0138cc08c0@nixpkgs.nixlore.dev>
In-Reply-To: <186981@nixpkgs.nixlore.dev>
References: <186981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186981/commits/6f0138cc08c0ad4921c8b7373261c709c1d09889
X-GitHub-Login: JonaEnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/microsoft-edge/browser.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index 227442b1e4b6..636d1a13791f 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
         glib nss nspr
       ];
       libGLESv2 = lib.makeLibraryPath [
-        xorg.libX11 xorg.libXext xorg.libxcb
+        xorg.libX11 xorg.libXext xorg.libxcb wayland
       ];
       libsmartscreen = lib.makeLibraryPath [
         libuuid stdenv.cc.cc.lib
