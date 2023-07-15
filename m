From: "April John" <30842467+CutestNekoAqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] Apply suggested changes to trelay by supersandro2000
Date: Sat, 15 Jul 2023 01:12:45 +0000
Message-ID: <243569.patch.8811500a671c@nixpkgs.nixlore.dev>
In-Reply-To: <243569@nixpkgs.nixlore.dev>
References: <243569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243569/commits/8811500a671c3fd01e5d070df52d0cc67c119853
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/linux/trelay/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/trelay/default.nix b/pkgs/os-specific/linux/trelay/default.nix
index e4caf96a4449..ddc9af7b224c 100644
--- a/pkgs/os-specific/linux/trelay/default.nix
+++ b/pkgs/os-specific/linux/trelay/default.nix
@@ -1,15 +1,15 @@
 { stdenv, lib, fetchFromGitHub, kernel, kmod }:
 let
-    v = "22.03.5";
+  version = "22.03.5";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   name = "trelay";
-  version = "${v}-${kernel.version}";
+  version = "${version}-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "openwrt";
     repo = "openwrt";
-    rev = "v${v}";
+    rev = "v${version}";
     hash = "sha256-Q0EdFPlOQl4XUtifAupNPor/QRthtijo7Xgo7rikW84=";
   };
 
