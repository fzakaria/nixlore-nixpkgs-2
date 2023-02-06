From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/54] cagebreak: depend on wayland-scanner
Date: Mon, 06 Feb 2023 10:15:52 +0000
Message-ID: <214906.patch.8d00b653a55a@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906/commits/8d00b653a55a38dba05017d34f4447f8b95020d7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently wayland-scanner is defined to be wayland.bin, but we want to
split wayland-scanner into a separate package.
---
 pkgs/applications/window-managers/cagebreak/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
index c897e3f66d8f..13618f6afb33 100644
--- a/pkgs/applications/window-managers/cagebreak/default.nix
+++ b/pkgs/applications/window-managers/cagebreak/default.nix
@@ -19,6 +19,7 @@
 , systemd
 , wayland
 , wayland-protocols
+, wayland-scanner
 , withXwayland ? true , xwayland
 , wlroots
 }:
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     scdoc
-    wayland
+    wayland-scanner
   ];
 
   buildInputs = [
