From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox: 3.3.5 -> 3.3.9
Date: Sat, 10 Dec 2022 19:52:52 +0000
Message-ID: <205536.patch.8ccdef60da8d@nixpkgs.nixlore.dev>
In-Reply-To: <205536@nixpkgs.nixlore.dev>
References: <205536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205536/commits/8ccdef60da8d6c9b25dca228681f11d7785b069e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 945182bc68d3f28cb83c9458faef63c43f27e5b8)
---
 pkgs/servers/web-apps/netbox/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
index 6d516161ab97..6e48ccd59e39 100644
--- a/pkgs/servers/web-apps/netbox/default.nix
+++ b/pkgs/servers/web-apps/netbox/default.nix
@@ -1,6 +1,7 @@
 { lib
 , pkgs
 , fetchFromGitHub
+, fetchpatch
 , nixosTests
 , python3
 
@@ -17,21 +18,26 @@ let
 in
 py.pkgs.buildPythonApplication rec {
     pname = "netbox";
-    version = "3.3.5";
+    version = "3.3.9";
+
+    format = "other";
 
     src = fetchFromGitHub {
       owner = "netbox-community";
       repo = pname;
       rev = "refs/tags/v${version}";
-      sha256 = "sha256-PHKAGIxajjpBNo40eeqhh1L6Cd3ahjKaHvVtDR5Pyt8=";
+      sha256 = "sha256-KhnxD5pjlEIgISl4RMbhLCDwgUDfGFRi88ZcP1ndMhI=";
     };
 
-    format = "other";
-
     patches = [
       # Allow setting the STATIC_ROOT from within the configuration and setting a custom redis URL
       ./config.patch
       ./graphql-3_2_0.patch
+      # fix compatiblity ith django 4.1
+      (fetchpatch {
+        url = "https://github.com/netbox-community/netbox/pull/10341/commits/ce6bf9e5c1bc08edc80f6ea1e55cf1318ae6e14b.patch";
+        sha256 = "sha256-aCPQp6k7Zwga29euASAd+f13hIcZnIUu3RPAzNPqgxc=";
+      })
     ];
 
     propagatedBuildInputs = with py.pkgs; [
