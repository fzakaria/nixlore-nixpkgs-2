From: "Matthew_Cash" <matthew@matthew-cash.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-unwrapped: don't require addons to be signed
Date: Tue, 11 Jul 2023 07:43:17 +0000
Message-ID: <242781.patch.941a22521ef6@nixpkgs.nixlore.dev>
In-Reply-To: <242781@nixpkgs.nixlore.dev>
References: <242781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242781/commits/941a22521ef678b92fc7ca77b57e27e556d1502a
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added MOZ_REQUIRE_SIGNING="" to firefox-devedition-unwrapped's configure options to match the official builds.
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index cc49947bbe45..7b58a2d5f8f5 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -54,7 +54,7 @@
     };
   };
 
-  firefox-devedition = buildMozillaMach rec {
+  firefox-devedition = (buildMozillaMach rec {
     pname = "firefox-devedition";
     version = "116.0b2";
     applicationName = "Mozilla Firefox Developer Edition";
@@ -81,7 +81,9 @@
       versionSuffix = "b[0-9]*";
       baseUrl = "https://archive.mozilla.org/pub/devedition/releases/";
     };
-  };
+  }).overrideAttrs (prev: {
+    env.MOZ_REQUIRE_SIGNING = "";
+  });
 
   firefox-esr-102 = buildMozillaMach rec {
     pname = "firefox-esr-102";
