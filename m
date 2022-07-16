From: "Simon Scatton" <simon.scatton@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] criterion: added metadata
Date: Sat, 16 Jul 2022 21:22:01 +0000
Message-ID: <181765.patch.9675a3f78830@nixpkgs.nixlore.dev>
In-Reply-To: <181765@nixpkgs.nixlore.dev>
References: <181765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181765/commits/9675a3f78830fb8624a2b27e71a1e4417e1fefd4
X-GitHub-Login: SDAChess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/criterion/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
index 792113d98ca2..c30e55d5d417 100644
--- a/pkgs/development/libraries/criterion/default.nix
+++ b/pkgs/development/libraries/criterion/default.nix
@@ -1,4 +1,5 @@
-{ stdenv
+{ lib
+, stdenv
 , fetchurl
 , autoPatchelfHook
 }:
@@ -25,4 +26,14 @@ stdenv.mkDerivation rec {
     mkdir $out
     cp -r criterion-${version}/* $out/
   '';
+  meta = with lib; {
+    description = "A cross-platform C and C++ unit testing framework for the 21th century";
+    homepage = "https://github.com/Snaipe/Criterion";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      thesola10
+      Yumasi
+    ];
+    platforms = platforms.unix;
+  };
 }
