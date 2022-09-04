From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.xfce4-notifyd: 0.6.3 -> 0.6.4
Date: Sun, 04 Sep 2022 16:09:12 +0000
Message-ID: <189738.patch.da59921cc0f6@nixpkgs.nixlore.dev>
In-Reply-To: <189738@nixpkgs.nixlore.dev>
References: <189738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189738/commits/da59921cc0f6973d492f31a9fd5b66f6b4b56c6c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix b/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
index 7f1197322dd8..8a376862d9c9 100644
--- a/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
@@ -12,9 +12,9 @@
 mkXfceDerivation {
   category = "apps";
   pname = "xfce4-notifyd";
-  version = "0.6.3";
+  version = "0.6.4";
 
-  sha256 = "sha256-JcHxqKLl4F4FQv7lE64gWUorCvl5g5mSD+jEmj1ORfY=";
+  sha256 = "sha256-H/qAfgwM0qaIxpVlSAUJJ4/Z3WtvYxJb2TtjKHK6AjE=";
 
   buildInputs = [
     gtk3
@@ -26,6 +26,8 @@ mkXfceDerivation {
     xfconf
   ];
 
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
   configureFlags = [
     "--enable-dbus-start-daemon"
   ];
