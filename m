From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] havoc: fix cross
Date: Sat, 22 Apr 2023 11:13:55 +0000
Message-ID: <227589.patch.2f3c3a5e7ecb@nixpkgs.nixlore.dev>
In-Reply-To: <227589@nixpkgs.nixlore.dev>
References: <227589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227589/commits/2f3c3a5e7ecb147db97e70a03e9f59aac10e82b9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses literal "pkg-config" rather than $PKG_CONFIG, but that's fine,
because the only thing it uses for is wayland-protocols, which is
architecture-independent, so we just move it into nativeBuildInputs
and get pkg-config from pkgsBuildBuild.
---
 .../applications/terminal-emulators/havoc/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/havoc/default.nix b/pkgs/applications/terminal-emulators/havoc/default.nix
index 80ede664b5b1..ca2f7b07a17f 100644
--- a/pkgs/applications/terminal-emulators/havoc/default.nix
+++ b/pkgs/applications/terminal-emulators/havoc/default.nix
@@ -3,8 +3,9 @@
 , fetchFromGitHub
 , libxkbcommon
 , pkg-config
-, wayland
 , wayland-protocols
+, wayland-scanner
+, wayland
 }:
 
 stdenv.mkDerivation rec {
@@ -18,14 +19,18 @@ stdenv.mkDerivation rec {
     hash = "sha256-jvGm2gFdMS61otETF7gOEpYn6IuLfqI95IpEVfIv+C4=";
   };
 
-  nativeBuildInputs = [
+  depsBuildBuild = [
     pkg-config
   ];
 
+  nativeBuildInputs = [
+    wayland-protocols
+    wayland-scanner
+  ];
+
   buildInputs = [
     libxkbcommon
     wayland
-    wayland-protocols
   ];
 
   dontConfigure = true;
