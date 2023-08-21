From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradience: add glib-networking to buildInputs
Date: Mon, 21 Aug 2023 10:45:39 +0000
Message-ID: <250529.patch.ac08996721fc@nixpkgs.nixlore.dev>
In-Reply-To: <250529@nixpkgs.nixlore.dev>
References: <250529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250529/commits/ac08996721fc184b1f91613105dfbd062ac0e8a8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gradience supports downloading community presets which are located
at GitHub using HTTPS:

https://github.com/GradienceTeam/Gradience/blob/af81166e2bca21b35948356753ea08ce5ba44ed0/gradience/backend/globals.py#L31-L34

However glib-networking is required for TLS support.

This patch adds this missing dependency to fix downloading Gradience
presets.
---
 pkgs/applications/misc/gradience/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/gradience/default.nix b/pkgs/applications/misc/gradience/default.nix
index 762408097108..fcb7d10c0162 100644
--- a/pkgs/applications/misc/gradience/default.nix
+++ b/pkgs/applications/misc/gradience/default.nix
@@ -6,6 +6,7 @@
 , ninja
 , pkg-config
 , glib
+, glib-networking
 , desktop-file-utils
 , gettext
 , librsvg
@@ -50,6 +51,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   buildInputs = [
+    glib-networking
     libadwaita
     libportal
     libportal-gtk4
