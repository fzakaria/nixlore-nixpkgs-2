From: "Dylan Baker" <dylan@pnwbakers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix drivers being ignored on aarch64 linux
Date: Fri, 09 Dec 2022 20:03:57 +0000
Message-ID: <205365.patch.98b0781130eb@nixpkgs.nixlore.dev>
In-Reply-To: <205365@nixpkgs.nixlore.dev>
References: <205365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205365/commits/98b0781130ebb3c58eeda27ecdc2d82686e81949
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `gallim-drivers`, `vulkan-drivers`, or `platforms` is passed the
"auto" value, then all other values are silently ignored. This will also
likely be disallowed in mesa 22.3 specifically because of this issue.

See: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/20210 for
more information
---
 pkgs/development/libraries/mesa/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index bcc34905a23f..9e596a912c9b 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -8,7 +8,8 @@
 , vulkan-loader, glslang
 , galliumDrivers ? ["auto"]
 # upstream Mesa defaults to only enabling swrast (aka lavapipe) on aarch64 for some reason, so force building the others
-, vulkanDrivers ? [ "auto" ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [ "broadcom" "freedreno" "panfrost" ]
+# Auto cannot be combined with other options, mesa will ignore those options
+, vulkanDrivers ? if stdenv.isLinux && stdenv.isAarch64 then [ "swrast" "broadcom" "freedreno" "panfrost" ] else [ "auto" ]
 , eglPlatforms ? [ "x11" ] ++ lib.optionals stdenv.isLinux [ "wayland" ]
 , vulkanLayers ? lib.optionals (!stdenv.isDarwin) [ "device-select" "overlay" ] # No Vulkan support on Darwin
 , OpenGL, Xplugin
