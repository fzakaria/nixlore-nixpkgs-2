From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mat2: Remove repetitions
Date: Mon, 08 Feb 2021 17:10:56 +0000
Message-ID: <112413.patch.2f66486460ff@nixpkgs.nixlore.dev>
In-Reply-To: <112413@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413/commits/2f66486460ff66e7ad1ba113afd822ee20d92c43
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mat2/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
index 3a2d7fad8b8a..bc00711a0ea1 100644
--- a/pkgs/tools/misc/mat2/default.nix
+++ b/pkgs/tools/misc/mat2/default.nix
@@ -10,18 +10,18 @@ python3Packages.buildPythonPackage rec {
 	};
 
 	propagatedBuildInputs =
-		with python3Packages; [
+		(with python3Packages; [
 			mutagen
 			pygobject3
-		] ++ [
-			pkgs.bubblewrap
-			pkgs.cairo
-			pkgs.exiftool
-			pkgs.ffmpeg
-			pkgs.librsvg
-			pkgs.poppler_gi
-			pkgs.gdk_pixbuf
-		];
+		]) ++ (with pkgs; [
+			bubblewrap
+			cairo
+			exiftool
+			ffmpeg
+			librsvg
+			poppler_gi
+			gdk_pixbuf
+		]);
 
 	# Test runner seems to have incorrect PATH
 	doCheck = false;
