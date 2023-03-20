From: "Michel van der Burg" <m@mbrg.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsurface: add dependencies for transports
Date: Mon, 20 Mar 2023 03:01:44 +0000
Message-ID: <222130.patch.a522aa61ee45@nixpkgs.nixlore.dev>
In-Reply-To: <222130@nixpkgs.nixlore.dev>
References: <222130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222130/commits/a522aa61ee451bde2b84990a71549e1e3f62bf5e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of libdivecomputer that subsurface uses was built without
libraries it needs for transports, this made it impossible to import
dives from a dive computer over USB.

(cherry picked from commit af4e12adb785c10892c61a1244bf86694c82782d)
---
 pkgs/applications/misc/subsurface/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index 55599a87b861..1bc2c2b6c976 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -9,8 +9,10 @@
 , qmake
 , curl
 , grantlee
+, hidapi
 , libgit2
 , libssh2
+, libusb1
 , libxml2
 , libxslt
 , libzip
@@ -44,9 +46,9 @@ let
 
     sourceRoot = "source/libdivecomputer";
 
-    nativeBuildInputs = [ autoreconfHook ];
+    nativeBuildInputs = [ autoreconfHook pkg-config ];
 
-    buildInputs = [ zlib ];
+    buildInputs = [ zlib libusb1 bluez hidapi ];
 
     enableParallelBuilding = true;
 
