From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fix installPhase
Date: Sat, 24 Apr 2021 10:39:41 +0000
Message-ID: <120512.patch.7447ecac3c1d@nixpkgs.nixlore.dev>
In-Reply-To: <120512@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512/commits/7447ecac3c1df71506b8f78a51468e3c5be71760
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libutp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
index 83ed3d9baf2d..f981ff8ff116 100644
--- a/pkgs/development/libraries/libutp/default.nix
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -11,10 +11,14 @@ stdenv.mkDerivation rec {
     owner = "bittorrent";
     repo = pname;
     rev = "2b364cbb0650bdab64a5de2abb4518f9f228ec44";
-    sha256 = "0z94v27c4aki4giq7551g1gnycxvi2inm2rfjmzqkc34w0n9kyqa";
+    sha256 = "0yaiqksimnhwh14kmsq4kcyq6662b4ask36ni6p5n14dbyq1h2s6";
   };
 
-  nativeBuildInputs = [ cmake ];
+  installPhase = ''
+    mkdir -p $out/lib $out/include/libutp
+    cp libutp.a libutp.so $out/lib/
+    cp *.h $out/include/libutp/
+  '';
 
   meta = with lib; {
     description = "uTorrent Transport Protocol library";
