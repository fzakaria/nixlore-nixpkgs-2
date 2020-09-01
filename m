From: "mohe2015" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] wordpress: Add update script
Date: Tue, 01 Sep 2020 14:50:56 +0000
Message-ID: <96910.patch.8ce3255e76b9@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910/commits/8ce3255e76b9e9c323a73eb7898e8f6fca401037
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/default.nix | 2 ++
 pkgs/servers/web-apps/wordpress/update.sh   | 7 +++++++
 2 files changed, 9 insertions(+)
 create mode 100755 pkgs/servers/web-apps/wordpress/update.sh

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 7dbf4054ef27..583ae1c3a94a 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     inherit (nixosTests) wordpress;
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     homepage = "https://wordpress.org";
     description = "WordPress is open source software you can use to create a beautiful website, blog, or app";
diff --git a/pkgs/servers/web-apps/wordpress/update.sh b/pkgs/servers/web-apps/wordpress/update.sh
new file mode 100755
index 000000000000..8b867741ad88
--- /dev/null
+++ b/pkgs/servers/web-apps/wordpress/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts jq
+
+set -eu -o pipefail
+
+version=$(curl --globoff "https://api.wordpress.org/core/version-check/1.7/" | jq -r '.offers[0].version')
+update-source-version wordpress $version
