From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] helvetica-neue-lt-std: fix build
Date: Mon, 30 May 2022 20:03:11 +0000
Message-ID: <175516.patch.154cb23a1276@nixpkgs.nixlore.dev>
In-Reply-To: <175516@nixpkgs.nixlore.dev>
References: <175516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175516/commits/154cb23a1276ec39678ae0c4d127c67e4ae8d984
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perms changed so the hash changed too

(cherry picked from commit 7a35874fc7511472363b4517491a660224dc8c80)
---
 pkgs/data/fonts/helvetica-neue-lt-std/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/helvetica-neue-lt-std/default.nix b/pkgs/data/fonts/helvetica-neue-lt-std/default.nix
index 19092cb06a54..904b7216f7a6 100644
--- a/pkgs/data/fonts/helvetica-neue-lt-std/default.nix
+++ b/pkgs/data/fonts/helvetica-neue-lt-std/default.nix
@@ -7,12 +7,17 @@ in fetchzip {
 
   url = "https://web.archive.org/web/20190823153624/http://ephifonts.com/downloads/helvetica-neue-lt-std.zip";
 
+  stripRoot = false;
+
   postFetch = ''
     mkdir -p $out/share/fonts
-    unzip -j $downloadedFile "Helvetica Neue LT Std/*.otf" -d $out/share/fonts/opentype
+    install -Dm644 $out/'Helvetica Neue LT Std'/*.otf -t $out/share/fonts/opentype
+    shopt -s extglob
+    rm -rf $out/!(share)
+    shopt -u extglob
   '';
 
-  sha256 = "0ampp9vf9xw0sdppl4lb9i9h75ywljhdcqmzh45mx2x9m7h6xgg9";
+  sha256 = "sha256-gM/QXrKI2xrrCBYt4R+Fk5Tj0AIkrnCP/pwgh0A/MyI=";
 
   meta = with lib; {
     homepage = "https://web.archive.org/web/20190926040940/http://www.ephifonts.com/free-helvetica-font-helvetica-neue-lt-std.html";
