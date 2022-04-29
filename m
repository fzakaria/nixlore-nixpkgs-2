From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xdg-desktop-portal: try to fix document-fuse tests
Date: Fri, 29 Apr 2022 15:34:49 +0000
Message-ID: <170918.patch.12cc98289e67@nixpkgs.nixlore.dev>
In-Reply-To: <170918@nixpkgs.nixlore.dev>
References: <170918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170918/commits/12cc98289e67087961cc00ea9bb907f00d34207c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was missing shebang patch.
But the portal still crashes so this is not sufficient.
---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 19a671e7e0b0..a353dc7c8194 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -14,6 +14,7 @@
 , libxml2
 , nixosTests
 , pipewire
+, python3
 , pkg-config
 , stdenv
 , substituteAll
@@ -59,6 +60,11 @@ stdenv.mkDerivation rec {
     json-glib
     libportal
     pipewire
+
+    # For document-fuse installed test.
+    (python3.withPackages (pp: with pp; [
+      pygobject3
+    ]))
   ] ++ lib.optionals enableGeoLocation [
     geoclue2
   ];
