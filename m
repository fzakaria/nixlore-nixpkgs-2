From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gnome.nautilus: Backport crash fix for search after copy/cut
Date: Sat, 22 Apr 2023 11:28:44 +0000
Message-ID: <227595.patch.6d001ab31a7f@nixpkgs.nixlore.dev>
In-Reply-To: <227595@nixpkgs.nixlore.dev>
References: <227595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227595/commits/6d001ab31a7fc1b2bd9d8d155d253928dada0b59
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/227595#pullrequestreview-1396700711
---
 pkgs/desktops/gnome/core/nautilus/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/desktops/gnome/core/nautilus/default.nix b/pkgs/desktops/gnome/core/nautilus/default.nix
index 11dac0484ba2..b0832180b38d 100644
--- a/pkgs/desktops/gnome/core/nautilus/default.nix
+++ b/pkgs/desktops/gnome/core/nautilus/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch2
 , meson
 , ninja
 , pkg-config
@@ -56,6 +57,14 @@ stdenv.mkDerivation rec {
       src = ./fix-paths.patch;
       inherit tracker;
     })
+
+    # Fix crash during search after "copy"/"cut" action selection
+    # Can be removed in 44.1
+    # https://gitlab.gnome.org/GNOME/nautilus/-/merge_requests/1155
+    (fetchpatch2 {
+      url = "https://gitlab.gnome.org/GNOME/nautilus/-/commit/f0f6c372802aabe7ba098d3af1f81cbc03eba27b.patch";
+      sha256 = "mlrLvNgDQvi4maa81ozu6DsDBVx9NrsgYzWN+oSboVQ=";
+    })
   ];
 
   nativeBuildInputs = [
