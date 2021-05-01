From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapFirefox: Make the desktop name suffix configurable for forceWayland
Date: Sat, 01 May 2021 03:36:43 +0000
Message-ID: <121356.patch.81f9512a703f@nixpkgs.nixlore.dev>
In-Reply-To: <121356@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356/commits/81f9512a703feb0016938919bb3d8c6f9c5068fb
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for hiding the suffix when Wayland is the only usable
display protocol on the system (e.g., Phosh without XWayland).
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 202821b0978b..84045911ac3b 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -30,6 +30,7 @@ let
     , extraNativeMessagingHosts ? []
     , pkcs11Modules ? []
     , forceWayland ? false
+    , waylandDesktopSuffix ? " (Wayland)"
     , useGlvnd ? true
     , cfg ? config.${browserName} or {}
 
@@ -166,7 +167,7 @@ let
         exec = "${browserName}${nameSuffix} %U";
         inherit icon;
         comment = "";
-        desktopName = "${desktopName}${nameSuffix}${lib.optionalString forceWayland " (Wayland)"}";
+        desktopName = "${desktopName}${nameSuffix}${lib.optionalString forceWayland waylandDesktopSuffix}";
         genericName = "Web Browser";
         categories = "Network;WebBrowser;";
         mimeType = lib.concatStringsSep ";" [
