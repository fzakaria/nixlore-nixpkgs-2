From: "Sage Hane" <sage@sagehane.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] river: make XWayland support optional
Date: Thu, 27 Jan 2022 13:36:26 +0000
Message-ID: <157002.patch.25ed77ebbdce@nixpkgs.nixlore.dev>
In-Reply-To: <157002@nixpkgs.nixlore.dev>
References: <157002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157002/commits/25ed77ebbdce8b762e20cb6f8b33b4cbd2f59d9d
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/river/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index ca95806b7920..1ff9aafa8926 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -13,8 +13,8 @@
 , udev
 , libevdev
 , libinput
-, libX11
 , libGL
+, xwaylandSupport ? true, libX11
 }:
 
 stdenv.mkDerivation rec {
@@ -39,9 +39,8 @@ stdenv.mkDerivation rec {
     udev
     libevdev
     libinput
-    libX11
     libGL
-  ];
+  ] ++ lib.optional xwaylandSupport libX11;
 
   dontConfigure = true;
 
@@ -51,7 +50,9 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    zig build -Drelease-safe -Dcpu=baseline -Dxwayland -Dman-pages --prefix $out install
+    zig build -Drelease-safe -Dcpu=baseline ${
+      lib.optionalString xwaylandSupport "-Dxwayland"
+      } -Dman-pages --prefix $out install
     runHook postInstall
   '';
 
