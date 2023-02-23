From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mako: add jq and systemd to PATH of makoctl
Date: Thu, 23 Feb 2023 11:13:03 +0000
Message-ID: <217830.patch.ffd0990ad12e@nixpkgs.nixlore.dev>
In-Reply-To: <217830@nixpkgs.nixlore.dev>
References: <217830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217830/commits/ffd0990ad12ed766686d476a3d68d4030141d173
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This closes NixOS/nixpkgs#217756

makoctl needs jq and busctl for some commands, so we need to inject
those into PATH for that script.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/misc/mako/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
index 42f3a271b969..6a1f4389b64b 100644
--- a/pkgs/applications/misc/mako/default.nix
+++ b/pkgs/applications/misc/mako/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, scdoc
-, systemd, pango, cairo, gdk-pixbuf
+, systemd, pango, cairo, gdk-pixbuf, jq
 , wayland, wayland-protocols
 , wrapGAppsHook }:
 
@@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
     "-Dsd-bus-provider=libsystemd"
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ systemd /* for busctl */ jq ]}"
+    )
+  '';
+
   meta = with lib; {
     description = "A lightweight Wayland notification daemon";
     homepage = "https://wayland.emersion.fr/mako/";
