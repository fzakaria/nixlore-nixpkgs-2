From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Requested by review https://github.com/NixOS/nixpkgs/pull/163859#discussion_r825456445
Date: Sat, 12 Mar 2022 15:35:43 +0000
Message-ID: <163859.patch.4d87b23116f0@nixpkgs.nixlore.dev>
In-Reply-To: <163859@nixpkgs.nixlore.dev>
References: <163859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163859/commits/4d87b23116f0ff78bb85074f2b4f60a2f60d323a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vte/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 739808dda98d..eae934a4ebb1 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -68,10 +68,6 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
-  mesonFlags = lib.optionals (!systemdSupport) [
-    "-D_systemd=false"
-  ];
-
   propagatedBuildInputs = [
     # Required by vte-2.91.pc.
     gtk3
@@ -79,6 +75,10 @@ stdenv.mkDerivation rec {
     pango
   ];
 
+  mesonFlags = lib.optionals (!systemdSupport) [
+    "-D_systemd=false"
+  ];
+
   postPatch = ''
     patchShebangs perf/*
     patchShebangs src/box_drawing_generate.sh
