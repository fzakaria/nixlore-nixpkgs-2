From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gupnp-idg: patch for gupnp 1.6, libsoup 3.x compat
Date: Sun, 13 Nov 2022 14:25:23 +0000
Message-ID: <201036.patch.6f30ca3f9b25@nixpkgs.nixlore.dev>
In-Reply-To: <201036@nixpkgs.nixlore.dev>
References: <201036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201036/commits/6f30ca3f9b2590b69883e3c80a530f61ace97795
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gupnp-igd/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/gupnp-igd/default.nix b/pkgs/development/libraries/gupnp-igd/default.nix
index 45e17704449d..50088a367d55 100644
--- a/pkgs/development/libraries/gupnp-igd/default.nix
+++ b/pkgs/development/libraries/gupnp-igd/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv
 , fetchurl
+, fetchpatch
 , pkg-config
 , meson
 , ninja
@@ -25,6 +26,18 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-S1EgCYqhPt0ngYup7k1/6WG/VAv1DQVv9wPGFUXgK+E=";
   };
 
+  patches = [
+    # both patches are unreleased commits for gupnp 1.6.x / libsoup 3.x compat
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gupnp-igd/-/commit/649b7100339c57531a8e31f69220f8e17f0860e0.diff";
+      sha256 = "sha256-5YxpClasT5ZUb4uKkN0nHxTColwcsSSKX6zdxjJZmn4=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gupnp-igd/-/commit/79a1e4cf8c256132978a1d8ab718c8ad132386de.diff";
+      sha256 = "sha256-1TFq+s5T7Ymq8g7gcbpMSHsBuncbl1JU4waOgk4mq/0=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
