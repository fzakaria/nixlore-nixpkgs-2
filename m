From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mailnag: Make it possible to override available plugins
Date: Thu, 30 Jul 2020 00:02:47 +0000
Message-ID: <94202.patch.dc825fe33d8e@nixpkgs.nixlore.dev>
In-Reply-To: <94202@nixpkgs.nixlore.dev>
References: <94202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94202/commits/dc825fe33d8eb95d6325514f36d48d511c652f86
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mailnag/default.nix            | 6 ++----
 pkgs/top-level/all-packages.nix                           | 8 +++++++-
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailnag/default.nix b/pkgs/applications/networking/mailreaders/mailnag/default.nix
index 4766939a4244..b44d90f1d760 100644
--- a/pkgs/applications/networking/mailreaders/mailnag/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailnag/default.nix
@@ -13,15 +13,13 @@
 , gsettings-desktop-schemas
 , glib
 , gobject-introspection
+# Available plugins (can be overriden)
+, availablePlugins
 # Plugins to install
 , plugins ? [ "goa" ]
 }:
 
 let
-  availablePlugins = {
-    # More are listed here: https://github.com/pulb/mailnag/#desktop-integration
-    goa = callPackage ./goa-plugin.nix { };
-  };
   # Get the list of plugins the user wants
   userPlugins = lib.attrVals plugins availablePlugins;
   # goa plugin requires gio's gnome-online-accounts which requires making sure
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0416c1d514e..87624159d762 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5153,7 +5153,13 @@ in
 
   mailhog = callPackage ../servers/mail/mailhog {};
 
-  mailnag = callPackage ../applications/networking/mailreaders/mailnag { };
+  mailnag = callPackage ../applications/networking/mailreaders/mailnag {
+    availablePlugins = {
+      # More are listed here: https://github.com/pulb/mailnag/#desktop-integration
+      # Use the attributes here as arguments to `plugins` list
+      goa = callPackage ../applications/networking/mailreaders/mailnag/goa-plugin.nix { };
+    };
+  };
 
   mailsend = callPackage ../tools/networking/mailsend { };
 
