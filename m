From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-music: 5.1.1 -> 7.0.0
Date: Fri, 13 May 2022 01:56:50 +0000
Message-ID: <172788.patch.9f8beb12368a@nixpkgs.nixlore.dev>
In-Reply-To: <172788@nixpkgs.nixlore.dev>
References: <172788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172788/commits/9f8beb12368a52871b0ae76e63b2aa30fbb59ed9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apps/elementary-music/default.nix         | 46 +++++--------------
 1 file changed, 12 insertions(+), 34 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-music/default.nix b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
index f43234faa405..aafa2aea5200 100644
--- a/pkgs/desktops/pantheon/apps/elementary-music/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
@@ -3,73 +3,51 @@
 , fetchFromGitHub
 , fetchpatch
 , nix-update-script
-, desktop-file-utils
 , meson
 , ninja
 , pkg-config
 , python3
 , vala
-, wrapGAppsHook
+, wrapGAppsHook4
 , glib
-, granite
+, granite7
 , gst_all_1
-, gtk3
-, libgda
-, libgee
-, libgpod
-, libhandy
-, libpeas
-, taglib
-, zeitgeist
+, gtk4
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-music";
-  version = "5.1.1";
+  version = "7.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "music";
     rev = version;
-    sha256 = "1wqsn4ss9acg0scaqpg514ll2dj3bl71wly4mm79qkinhy30yv9n";
+    sha256 = "sha256-fZbOjZd6udJWM+jWXCmGwt6cyl/lXPsgM9XeTScbqts=";
   };
 
   patches = [
-    # Upstream code not respecting our localedir
-    # https://github.com/elementary/music/pull/648
+    # Use file basename for fallback audio object title
+    # https://github.com/elementary/music/pull/710
     (fetchpatch {
-      url = "https://github.com/elementary/music/commit/aea97103d59afd213467403a48788e476e47c4c3.patch";
-      sha256 = "1ayj8l6lb19hhl9bhsdfbq7jgchfmpjx0qkljnld90czcksn95yx";
-    })
-    # Fix build with meson 0.61
-    # https://github.com/elementary/music/pull/674
-    (fetchpatch {
-      url = "https://github.com/elementary/music/commit/fb3d840049c1e2e0bf8fdddea378a2db647dd096.patch";
-      sha256 = "sha256-tQZv7hZExLqbkGXahZxDfg7bkgwCKYbDholC2zuwlNw=";
+      url = "https://github.com/elementary/music/commit/97a437edc7652e0b85b7d3c6fd87089c14ec02e2.patch";
+      sha256 = "sha256-VmK5dKfSKWAIxfaKXsC8tjg6Pqq1XSGxJDQOZWJX92w=";
     })
   ];
 
   nativeBuildInputs = [
-    desktop-file-utils
     meson
     ninja
     pkg-config
     python3
     vala
-    wrapGAppsHook
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     glib
-    granite
-    gtk3
-    libgda
-    libgee
-    libgpod
-    libhandy
-    libpeas
-    taglib
-    zeitgeist
+    granite7
+    gtk4
   ] ++ (with gst_all_1; [
     gst-plugins-bad
     gst-plugins-base
