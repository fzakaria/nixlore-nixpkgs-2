From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: Actually build more Vulkan drivers on aarch64-linux
Date: Sat, 03 Dec 2022 12:32:06 +0000
Message-ID: <204276.patch.efc3f4be8df5@nixpkgs.nixlore.dev>
In-Reply-To: <204276@nixpkgs.nixlore.dev>
References: <204276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204276/commits/efc3f4be8df596739fa8165281ab375537e1fb4c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `auto` exists, the entire list of Vulkan drivers is replaced
so our additions aren't honored:

<https://gitlab.freedesktop.org/mesa/mesa/-/blob/ef168a57b9c87cc3c120e5a750adde582dc2cad1/meson.build#L258-277>

Co-authored-by: K900 <me@0upti.me>
(cherry picked from commit fa9f9f8361dcc87cbc496d76ff0cd6a40083c58f)
---
 pkgs/development/libraries/mesa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 54c1e8acf041..276df6082b00 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -8,7 +8,7 @@
 , vulkan-loader, glslang
 , galliumDrivers ? ["auto"]
 # upstream Mesa defaults to only enabling swrast (aka lavapipe) on aarch64 for some reason, so force building the others
-, vulkanDrivers ? [ "auto" ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [ "broadcom" "freedreno" "panfrost" ]
+, vulkanDrivers ? if (stdenv.isLinux && stdenv.isAarch64) then [ "swrast" "broadcom" "freedreno" "panfrost" ] else [ "auto" ]
 , eglPlatforms ? [ "x11" ] ++ lib.optionals stdenv.isLinux [ "wayland" ]
 , vulkanLayers ? lib.optionals (!stdenv.isDarwin) [ "device-select" "overlay" ] # No Vulkan support on Darwin
 , OpenGL, Xplugin
