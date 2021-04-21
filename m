From: "Mihai Fufezan" <36706276+fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/misc/hunter/default.nix
Date: Wed, 21 Apr 2021 16:29:45 +0000
Message-ID: <120084.patch.34b38394f560@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084/commits/34b38394f56021c9cd9dd884e00035ad244e5e0c
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/applications/misc/hunter/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
index 2572209e8a39..8af8a188e5dd 100644
--- a/pkgs/applications/misc/hunter/default.nix
+++ b/pkgs/applications/misc/hunter/default.nix
@@ -53,12 +53,13 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ makeWrapper pkg-config ];
   buildInputs = [
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-plugins-bad
-  ] ++ lib.optionals stdenv.isDarwin [ CoreServices IOKit Security ];
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-plugins-bad
+  ]) ++ lib.optionals stdenv.isDarwin [ CoreServices IOKit Security ];
 
   cargoBuildFlags = [ "--no-default-features" "--features=img,video" ];
 
