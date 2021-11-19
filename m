From: =?utf-8?q?Amy_de_Buitl=C3=A9ir?= <amy@nualeargais.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] yambar: support both wayland and x11
Date: Fri, 19 Nov 2021 00:53:38 +0000
Message-ID: <146568.patch.06f0c71c28f1@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568/commits/06f0c71c28f1dccf159d5af4759236e3b9374cb2
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yambar/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/yambar/default.nix b/pkgs/applications/misc/yambar/default.nix
index 4320b0d296b2..8b22c23c3b84 100644
--- a/pkgs/applications/misc/yambar/default.nix
+++ b/pkgs/applications/misc/yambar/default.nix
@@ -16,7 +16,7 @@
 , wayland
 , wayland-scanner
 , wayland-protocols
-, waylandSupport ? false
+, waylandSupport ? true
 # Xorg backend
 , x11Support ? true
 , libxcb
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
     pixman
     tllist
     udev
+  ] ++ lib.optionals (waylandSupport) [
     wayland
     wayland-protocols
   ] ++ lib.optionals (x11Support) [
