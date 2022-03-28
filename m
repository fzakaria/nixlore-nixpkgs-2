From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapFirefox: add manage-storage support
Date: Mon, 28 Mar 2022 20:41:36 +0000
Message-ID: <166141.patch.068b5159d561@nixpkgs.nixlore.dev>
In-Reply-To: <166141@nixpkgs.nixlore.dev>
References: <166141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166141/commits/068b5159d5613e2d4b739936acaa640bf16eeed4
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index d5055f04ed82..dbb44848aeb6 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -30,6 +30,7 @@ let
     , icon ? applicationName
     , wmClass ? null
     , extraNativeMessagingHosts ? []
+    , managedStorage ? []
     , pkcs11Modules ? []
     , forceWayland ? false
     , useGlvnd ? true
@@ -282,6 +283,12 @@ let
 
         install -D -t $out/share/applications $desktopItem/share/applications/*
 
+        # https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/Native_manifests#managed_storage_manifests
+        mkdir -p $out/lib/mozilla/managed-storage
+        for ext in ${toString managedStorage}; do
+            ln -sLt $out/lib/mozilla/managed-storage $ext/lib/mozilla/managed-storage/*
+        done
+
         mkdir -p $out/lib/mozilla/native-messaging-hosts
         for ext in ${toString nativeMessagingHosts}; do
             ln -sLt $out/lib/mozilla/native-messaging-hosts $ext/lib/mozilla/native-messaging-hosts/*
