From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sanjuuni: 0.3 -> 0.4
Date: Sun, 26 Feb 2023 22:45:45 +0000
Message-ID: <218516.patch.4591fc2d38ae@nixpkgs.nixlore.dev>
In-Reply-To: <218516@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516/commits/4591fc2d38ae4b5a84edb29b9d0a658e170b3f28
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit bumps Sanjuuni's version. It also
adds OpenCL as a new dependency.

Changelog: https://github.com/MCJack123/sanjuuni/releases/tag/0.4
---
 pkgs/tools/graphics/sanjuuni/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
index a0b2accb6b02..71807b0db019 100644
--- a/pkgs/tools/graphics/sanjuuni/default.nix
+++ b/pkgs/tools/graphics/sanjuuni/default.nix
@@ -4,17 +4,19 @@
 , pkg-config
 , ffmpeg
 , poco
+, ocl-icd
+, opencl-clhpp
 }:
 
 stdenv.mkDerivation rec {
   pname = "sanjuuni";
-  version = "0.3";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "MCJack123";
     repo = "sanjuuni";
     rev = version;
-    sha256 = "sha256-8IbdLXWUtT2VN6Eu1b8x4DnyI8JOd/12t0XDa6o3N+A=";
+    sha256 = "sha256-wgtyrik4Z5AXd8MHkiMuxMpGh/xcEtNqivyhvL68aac=";
   };
 
   nativeBuildInputs = [
@@ -24,6 +26,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ffmpeg
     poco
+    ocl-icd
+    opencl-clhpp
   ];
 
   installPhase = ''
