From: "Christian Stewart" <christian@paral.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gstreamer: needs Xext build input when x11 is enabled
Date: Thu, 29 Oct 2020 11:53:49 +0000
Message-ID: <102032.patch.2537e1169c79@nixpkgs.nixlore.dev>
In-Reply-To: <102032@nixpkgs.nixlore.dev>
References: <102032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102032/commits/2537e1169c7955448bc26f5b1b7aa15773c57ffa
X-GitHub-Login: paralin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #102023

Signed-off-by: Christian Stewart <christian@paral.in>
---
 pkgs/development/libraries/gstreamer/base/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 00f3ecd449d1..db964c5c43f8 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -21,6 +21,7 @@
 , libGL
 , enableX11 ? stdenv.isLinux
 , libXv
+, libXext
 , enableWayland ? stdenv.isLinux
 , wayland
 , wayland-protocols
@@ -84,6 +85,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals enableAlsa [
     alsaLib
   ] ++ lib.optionals enableX11 [
+    libXext
     libXv
     pango
   ] ++ lib.optionals enableWayland [
