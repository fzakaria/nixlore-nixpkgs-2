From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/72] loki-lib: compile with c++11
Date: Sun, 05 Jun 2022 14:47:19 +0000
Message-ID: <176402.patch.c2ceee505a47@nixpkgs.nixlore.dev>
In-Reply-To: <176402@nixpkgs.nixlore.dev>
References: <176402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176402/commits/c2ceee505a470d5f0b9740cea869701ffab5dade
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b6301d6564cde7509895a222e2eea8fe347029c)
It wouldn't build otherwise.
---
 pkgs/development/libraries/loki/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/loki/default.nix b/pkgs/development/libraries/loki/default.nix
index 49b850eae65b..d89df53907be 100644
--- a/pkgs/development/libraries/loki/default.nix
+++ b/pkgs/development/libraries/loki/default.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
     make build-shared
   '';
 
+  NIX_CFLAGS_COMPILE = [
+    "-std=c++11"
+  ];
+
   enableParallelBuilding = true;
 
   meta = with lib; {
