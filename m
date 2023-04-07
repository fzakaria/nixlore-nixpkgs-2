From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speechd conditional
Date: Fri, 07 Apr 2023 07:23:39 +0000
Message-ID: <225113.patch.765a1ecef60d@nixpkgs.nixlore.dev>
In-Reply-To: <225113@nixpkgs.nixlore.dev>
References: <225113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225113/commits/765a1ecef60de5cc7c4e745b921a049e02a2d102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index a839ccc5eb45..f7c8042cb5c6 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -148,7 +148,11 @@ let
       glib gtk3 dbus-glib
       libXScrnSaver libXcursor libXtst libxshmfence libGLU libGL
       mesa # required for libgbm
-      pciutils protobuf speechd libXdamage at-spi2-core
+      pciutils protobuf
+    ] ++ lib.optional speechSupport [
+      speechd
+    ] ++ [
+      libXdamage at-spi2-core
       pipewire
       libva
       libdrm wayland mesa.drivers libxkbcommon
