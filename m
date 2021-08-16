From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] collectd: move IOKit input to all-packages.nix
Date: Mon, 16 Aug 2021 20:02:10 +0000
Message-ID: <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
In-Reply-To: <134352@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352/commits/4dacd7461fa6f5bd0f4cb15e1f996e79e8379f42
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/collectd/plugins.nix | 3 +--
 pkgs/top-level/all-packages.nix        | 1 +
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index df99c60c3ef0..6438a545a485 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -40,6 +40,7 @@
 , varnish
 , xen
 , yajl
+, IOKit
 # Defaults to `null` for all supported plugins,
 # list of plugin names for a custom build
 , enabledPlugins ? null
@@ -47,8 +48,6 @@
 }:
 
 let
-  inherit (darwin.apple_sdk.frameworks) IOKit;
-
   # Plugins that have dependencies.
   # Please help to extend these!
   plugins = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 982122bf59ed..0f5dc92affed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3788,6 +3788,7 @@ with pkgs;
   collectd = callPackage ../tools/system/collectd {
     libsigrok = libsigrok_0_3; # not compatible with >= 0.4.0 yet
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
+    inherit (darwin.apple_sdk.frameworks) IOKit;
   };
 
   collectd-data = callPackage ../tools/system/collectd/data.nix { };
