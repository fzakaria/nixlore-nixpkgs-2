From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-chrome: add vulkan support
Date: Thu, 11 Mar 2021 23:51:04 +0000
Message-ID: <116007.patch.2fad2f2d6889@nixpkgs.nixlore.dev>
In-Reply-To: <116007@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007/commits/2fad2f2d68890dedf0f7d52667e344b5780977d8
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/google-chrome/default.nix             | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index bc5922222aba..b208ebf2ab03 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -42,6 +42,9 @@
 
 # For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
 , libvaSupport ? true, libva
+
+# For Vulkan support (--enable-features=Vulkan)
+, vulkanSupport ? true, vulkan-loader
 }:
 
 with lib;
@@ -67,6 +70,7 @@ let
     libxkbcommon wayland
   ] ++ optional pulseSupport libpulseaudio
     ++ optional libvaSupport libva
+    ++ optional vulkanSupport vulkan-loader
     ++ [ gtk3 ];
 
   suffix = if channel != "stable" then "-" + channel else "";
