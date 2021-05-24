From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phosh: Fix session management
Date: Mon, 24 May 2021 07:43:43 +0000
Message-ID: <124232.patch.f9a619ffb6e7@nixpkgs.nixlore.dev>
In-Reply-To: <124232@nixpkgs.nixlore.dev>
References: <124232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124232/commits/f9a619ffb6e7be9dffcff4cd03d57f1c7453060a
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaults to using legacy session management in gnome-session.
---
 pkgs/applications/window-managers/phosh/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 64677c8505f5..3073bcaf0379 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -24,6 +24,7 @@
 , networkmanager
 , polkit
 , libsecret
+, writeShellScript
 , writeText
 }:
 
@@ -36,9 +37,15 @@ let
     sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
   };
 
-  executable = writeText "phosh" ''
+  executable = writeShellScript "phosh" ''
+    if [ -z "$ENABLE_SYSTEMD_SESSION" ]; then
+      SESSION_MANAGER="--builtin"
+    else
+      SESSION_MANAGER="--systemd"
+    fi
+
     PHOC_INI=@out@/share/phosh/phoc.ini
-    GNOME_SESSION_ARGS="--disable-acceleration-check --session=phosh --debug"
+    GNOME_SESSION_ARGS="--disable-acceleration-check --session=phosh --debug $SESSION_MANAGER"
 
     if [ -f /etc/phosh/phoc.ini ]; then
       PHOC_INI=/etc/phosh/phoc.ini
