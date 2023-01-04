From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: fix binary name on darwin
Date: Wed, 04 Jan 2023 01:54:03 +0000
Message-ID: <208965.patch.aff3f4056a32@nixpkgs.nixlore.dev>
In-Reply-To: <208965@nixpkgs.nixlore.dev>
References: <208965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208965/commits/aff3f4056a32b2f248528cf8395b8a82e81cdddf
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 9c996e321152..c733cac85a1a 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -161,7 +161,9 @@ stdenv.mkDerivation rec {
     "-DSLIC3R_GTK=3"
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    ln -s "$out/bin/PrusaSlicer" "$out/bin/prusa-slicer"
+  '' + ''
     ln -s "$out/bin/prusa-slicer" "$out/bin/prusa-gcodeviewer"
 
     mkdir -p "$out/lib"
