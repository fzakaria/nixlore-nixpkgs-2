From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce: fix previously removed alias
Date: Wed, 19 Jan 2022 22:20:02 +0000
Message-ID: <155745.patch.746d67bf223d@nixpkgs.nixlore.dev>
In-Reply-To: <155745@nixpkgs.nixlore.dev>
References: <155745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155745/commits/746d67bf223db43c71161575da39fa683b1264c6
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome.vte` alias was removed in
e703bc0ade3b6a3669f77d0acede1c2047e51fc2 but still referenced. I
replaced it as recommended.

Fixes #155549
---
 pkgs/desktops/xfce/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index ccbeff5c37cb..2729df647218 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -215,7 +215,8 @@ lib.makeScope pkgs.newScope (self: with self; {
   libxfcegui4 = throw "libxfcegui4 is the deprecated Xfce GUI library. It has been superseded by the libxfce4ui library";
   xinitrc = xfce4-session.xinitrc;
   inherit (pkgs.gnome2) libglade;
-  inherit (pkgs.gnome) vte gtksourceview;
+  inherit (pkgs.gnome) gtksourceview;
+  inherit (pkgs) vte;
   xfce4-mixer-pulse = xfce4-mixer;
   thunar-bare = thunar.override {
     thunarPlugins = [];
