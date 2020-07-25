From: "MetaDark" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsflash: fix loading external https content
Date: Sat, 25 Jul 2020 21:40:37 +0000
Message-ID: <93852.patch.4b288de0bb9d@nixpkgs.nixlore.dev>
In-Reply-To: <93852@nixpkgs.nixlore.dev>
References: <93852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93852/commits/4b288de0bb9d2b72dc5a5ae5deb5a46702dcc0d5
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/newsflash/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
index 3023ca28bfe3..a7be8722d49b 100644
--- a/pkgs/applications/networking/feedreaders/newsflash/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsflash/default.nix
@@ -7,6 +7,7 @@
 , ninja
 , pkg-config
 , wrapGAppsHook
+, glib-networking
 , gsettings-desktop-schemas
 , gtk3
 , libhandy
@@ -54,6 +55,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     gdk-pixbuf
     glib
+    glib-networking # TLS support for loading external content in webkitgtk WebView (eg. images)
     gsettings-desktop-schemas # used to get system default font in src/article_view/mod.rs
     gtk3
     libhandy
