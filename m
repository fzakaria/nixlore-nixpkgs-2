From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crosvm: switch back to upstream virglrenderer
Date: Sun, 04 Sep 2022 19:27:08 +0000
Message-ID: <189768.patch.cb10a5406c9c@nixpkgs.nixlore.dev>
In-Reply-To: <189768@nixpkgs.nixlore.dev>
References: <189768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189768/commits/cb10a5406c9c73274434603c1c18e176051d448d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have virglrenderer 0.10.0, which includes everything crosvm
needs that wasn't in 0.9.1.
---
 .../virtualization/crosvm/default.nix         | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
index bd2c8badce54..a4de1433ae73 100644
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ b/pkgs/applications/virtualization/crosvm/default.nix
@@ -3,7 +3,10 @@
 , libcap, libdrm, libepoxy, minijail, virglrenderer, wayland, wayland-protocols
 }:
 
-let
+rustPlatform.buildRustPackage rec {
+  pname = "crosvm";
+  version = "104.0";
+
   src = fetchgit {
     url = "https://chromium.googlesource.com/crosvm/crosvm";
     rev = "265aab613b1eb31598ea0826f04810d9f010a2c6";
@@ -11,18 +14,6 @@ let
     fetchSubmodules = true;
   };
 
-  # use vendored virglrenderer
-  virglrenderer' = virglrenderer.overrideAttrs (oa: {
-    src = "${src}/third_party/virglrenderer";
-  });
-in
-
-rustPlatform.buildRustPackage rec {
-  pname = "crosvm";
-  version = "104.0";
-
-  inherit src;
-
   separateDebugInfo = true;
 
   patches = [
@@ -34,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ minijail-tools pkg-config protobuf wayland-scanner ];
 
   buildInputs = [
-    libcap libdrm libepoxy minijail virglrenderer' wayland wayland-protocols
+    libcap libdrm libepoxy minijail virglrenderer wayland wayland-protocols
   ];
 
   arch = stdenv.hostPlatform.parsed.cpu.name;
