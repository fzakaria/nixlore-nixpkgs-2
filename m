From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: rename extensionUuid to uuid
Date: Sat, 03 Jul 2021 20:10:11 +0000
Message-ID: <129173.patch.b47bfefb2123@nixpkgs.nixlore.dev>
In-Reply-To: <129173@nixpkgs.nixlore.dev>
References: <129173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129173/commits/b47bfefb2123fd5f32fb945b1fcf225f6a2baa09
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/buildGnomeExtension.nix | 2 +-
 pkgs/desktops/gnome/extensions/default.nix             | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
index 3be7f5c8789a..79c7a1c15604 100644
--- a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
+++ b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
@@ -50,7 +50,7 @@ let
     passthru = {
       extensionPortalSlug = pname;
       # Store the extension's UUID, because we might need it at some places
-      extensionUuid = uuid;
+      inherit uuid;
     };
   };
 in
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
index 0e1167561ebe..fa294580e98c 100644
--- a/pkgs/desktops/gnome/extensions/default.nix
+++ b/pkgs/desktops/gnome/extensions/default.nix
@@ -32,7 +32,7 @@ let
   # Map the list of extensions to an attrset based on the UUID as key
   mapUuidNames = extensions:
     lib.trivial.pipe extensions [
-      (map (extension: lib.nameValuePair extension.extensionUuid extension))
+      (map (extension: lib.nameValuePair extension.uuid extension))
       builtins.listToAttrs
     ];
 
@@ -42,13 +42,13 @@ let
     # Filter out all extensions that map to null
     (lib.filter (extension:
       !(
-        (builtins.hasAttr extension.extensionUuid extensionRenames)
-        && ((builtins.getAttr extension.extensionUuid extensionRenames) == null)
+        (builtins.hasAttr extension.uuid extensionRenames)
+        && ((builtins.getAttr extension.uuid extensionRenames) == null)
       )
     ))
     # Map all extensions to their pname, with potential overwrites
     (map (extension:
-      lib.nameValuePair (extensionRenames.${extension.extensionUuid} or extension.extensionPortalSlug) extension
+      lib.nameValuePair (extensionRenames.${extension.uuid} or extension.extensionPortalSlug) extension
     ))
     builtins.listToAttrs
   ];
