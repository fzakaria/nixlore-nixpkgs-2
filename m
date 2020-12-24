From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchurl: strip query from filename
Date: Thu, 24 Dec 2020 02:28:33 +0000
Message-ID: <107515.patch.474dfb425953@nixpkgs.nixlore.dev>
In-Reply-To: <107515@nixpkgs.nixlore.dev>
References: <107515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107515/commits/474dfb425953b2129b7925509ab4969bccb0cf3c
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix                         | 22 +++++++++-------------
 pkgs/build-support/fetchurl/default.nix |  2 +-
 2 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 5010d9159cb8..4cec2d63ce9e 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -536,21 +536,17 @@ rec {
       then parse x
       else x.version or (parse x.name);
 
-  /* Extract name with version from URL. Ask for separator which is
-     supposed to start extension.
+  /* Extract filename from URL, with query component or tailing slash striped.
 
      Example:
-       nameFromURL "https://nixos.org/releases/nix/nix-1.7/nix-1.7-x86_64-linux.tar.bz2" "-"
-       => "nix"
-       nameFromURL "https://nixos.org/releases/nix/nix-1.7/nix-1.7-x86_64-linux.tar.bz2" "_"
-       => "nix-1.7-x86"
-  */
-  nameFromURL = url: sep:
-    let
-      components = splitString "/" url;
-      filename = lib.last components;
-      name = head (splitString sep filename);
-    in assert name != filename; name;
+       nameFromURL "https://bug-220081-attachments.webkit.org/attachment.cgi?id=416707&action=diff&format=raw"
+       => "attachment.cgi"
+       nameFromURL "http://git.savannah.gnu.org/cgit/mailutils.git/patch/?id=37713b42a501892469234b90454731d8d8b7a3e6"
+       => "patch"
+       nameFromURL "http://git.savannah.gnu.org/cgit/mailutils.git/patch/"
+       => "patch"
+  # */
+  nameFromURL = url: baseNameOf (head (splitString "?" url));
 
   /* Create an --{enable,disable}-<feat> string that can be passed to
      standard GNU Autoconf scripts.
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index c65738aef41a..b8b5fb761f5c 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -122,7 +122,7 @@ stdenvNoCC.mkDerivation {
   name =
     if showURLs then "urls"
     else if name != "" then name
-    else baseNameOf (toString (builtins.head urls_));
+    else lib.nameFromURL (toString (builtins.head urls_));
 
   builder = ./builder.sh;
 
