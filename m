From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] webkitgtk: fix keypress on Darwin
Date: Mon, 07 Jun 2021 17:38:10 +0000
Message-ID: <126101.patch.79148c13f00f@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101/commits/79148c13f00f5d615645f26205332530a31c0086
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index fd0b4c595708..9c7b1317143d 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -111,6 +111,14 @@ stdenv.mkDerivation rec {
       excludes = [ "Source/WebKit/ChangeLog" ];
     })
 
+    # keypresses are ignored with the GTK Quartz backend
+    # https://bugs.webkit.org/show_bug.cgi?id=227360
+    (fetchpatch {
+      url = "https://bug-227360-attachments.webkit.org/attachment.cgi?id=432180";
+      sha256 = "sha256-1JLJKu0G1hRTzqcHsZgbXIp9ZekwbYFWg/MtwB4jTjc=";
+      excludes = [ "Source/WebKit/ChangeLog" ];
+    })
+
     # hides webkit processes from the macOS Dock
     # https://source.atlas.engineer/view/repository/macports-port
     ./0001-Prevent-WebKitWebProcess-from-being-in-the-dock-or-p.patch
