From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ephemeral: Patch to disable paid and native infobars
Date: Mon, 03 Aug 2020 21:59:56 +0000
Message-ID: <94626.patch.9908512cf9a7@nixpkgs.nixlore.dev>
In-Reply-To: <94626@nixpkgs.nixlore.dev>
References: <94626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94626/commits/9908512cf9a7b0e912a2ed6a65fcfacbd79693b4
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/ephemeral/default.nix   |  8 +++++++-
 .../disable_paid_and_native_infobars.patch      | 17 +++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/browsers/ephemeral/disable_paid_and_native_infobars.patch

diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
index 69e8179489cf..9b2a8ed065ec 100644
--- a/pkgs/applications/networking/browsers/ephemeral/default.nix
+++ b/pkgs/applications/networking/browsers/ephemeral/default.nix
@@ -15,6 +15,7 @@
 , webkitgtk
 , wrapGAppsHook
 , glib-networking
+, disableInfobars ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -28,6 +29,11 @@ stdenv.mkDerivation rec {
     sha256 = "1lzcwaczh601kwbx7fzg32nrzlg67asby7p86qy10qz86xf4g608";
   };
 
+  patches = stdenv.lib.optionalString disableInfobars [
+    ## Disable infobars regarding app not running on ElementaryOS and donation recommendation
+    ./disable_paid_and_native_infobars.patch
+  ];
+
   nativeBuildInputs = [
     desktop-file-utils
     gettext
@@ -65,6 +71,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/cassidyjames/ephemeral";
     maintainers = with maintainers; [ xiorcale ] ++ pantheon.maintainers;
     platforms = platforms.linux;
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
   };
 }
diff --git a/pkgs/applications/networking/browsers/ephemeral/disable_paid_and_native_infobars.patch b/pkgs/applications/networking/browsers/ephemeral/disable_paid_and_native_infobars.patch
new file mode 100644
index 000000000000..8b4262aad348
--- /dev/null
+++ b/pkgs/applications/networking/browsers/ephemeral/disable_paid_and_native_infobars.patch
@@ -0,0 +1,17 @@
+ {a => b}/src/Application.vala | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+diff --git a/src/Application.vala b/src/Application.vala
+index 74f5cd2..7d7dbde 100644
+--- a/src/Application.vala
++++ b/src/Application.vala
+@@ -40,8 +40,8 @@ public class Ephemeral.Application : Gtk.Application {
+     public Gtk.IconSize icon_size = Gtk.IconSize.SMALL_TOOLBAR;
+ 
+     public bool ask_default_for_session = true;
+-    public bool warn_native_for_session = true;
+-    public bool warn_paid_for_session = true;
++    public bool warn_native_for_session = false;
++    public bool warn_paid_for_session = false;
+     public int64 last_external_open = int64.MIN;
+ 
+     private bool opening_link = false;
