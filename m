From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsflash: fix xdg-open link
Date: Mon, 07 Jun 2021 12:38:27 +0000
Message-ID: <126062.patch.5a6ff6c275e4@nixpkgs.nixlore.dev>
In-Reply-To: <126062@nixpkgs.nixlore.dev>
References: <126062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126062/commits/5a6ff6c275e4ded492a7af421a56eb32e4a66c5c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/feedreaders/newsflash/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
index f93b8ed50b75..b5011c122d95 100644
--- a/pkgs/applications/networking/feedreaders/newsflash/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsflash/default.nix
@@ -16,6 +16,7 @@
 , glib-networking
 , librsvg
 , gst_all_1
+, xdg-utils
 }:
 
 stdenv.mkDerivation rec {
@@ -78,6 +79,9 @@ stdenv.mkDerivation rec {
     sqlite
     webkitgtk
 
+    # open link in browser
+    xdg-utils
+
     # TLS support for loading external content in webkitgtk WebView
     glib-networking
 
