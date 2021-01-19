From: "jD91mZM2" <me@krake.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chromium: Set policy DefaultSearchProviderEnabled
Date: Tue, 19 Jan 2021 07:41:37 +0000
Message-ID: <109913.patch.921b358a49bb@nixpkgs.nixlore.dev>
In-Reply-To: <109913@nixpkgs.nixlore.dev>
References: <109913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109913/commits/921b358a49bbb4efe9acca48dad976b32daa5ca9
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ungoogled-chromium will have this off by default, so to make the
defaultSearchProviderSearchURL option work there we'll need to set this
explicitly. Seems like a good idea regardless.
---
 nixos/modules/programs/chromium.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index b727f850a949..ff3c57b25fb2 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -7,6 +7,7 @@ let
 
   defaultProfile = filterAttrs (k: v: v != null) {
     HomepageLocation = cfg.homepageLocation;
+    DefaultSearchProviderEnabled = cfg.defaultSearchProviderSearchURL != null;
     DefaultSearchProviderSearchURL = cfg.defaultSearchProviderSearchURL;
     DefaultSearchProviderSuggestURL = cfg.defaultSearchProviderSuggestURL;
     ExtensionInstallForcelist = cfg.extensions;
