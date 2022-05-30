From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] xkcd-font: use a simpler method to remove unneeded files
Date: Mon, 30 May 2022 20:03:14 +0000
Message-ID: <175516.patch.71a86044378f@nixpkgs.nixlore.dev>
In-Reply-To: <175516@nixpkgs.nixlore.dev>
References: <175516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175516/commits/71a86044378f176a98758a88c723ce5e1b156297
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 134f0109742cf9ed541cefa9e58c69b9fd21925c)
---
 pkgs/data/fonts/xkcd-font/default.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/data/fonts/xkcd-font/default.nix b/pkgs/data/fonts/xkcd-font/default.nix
index af79e7f1d8f1..cfdd3c0eae0b 100644
--- a/pkgs/data/fonts/xkcd-font/default.nix
+++ b/pkgs/data/fonts/xkcd-font/default.nix
@@ -11,20 +11,12 @@ in fetchFromGitHub {
   rev = "5632fde618845dba5c22f14adc7b52bf6c52d46d";
 
   postFetch = ''
-    pushd $out
+    install -Dm444 -t $out/share/fonts/opentype/ $out/xkcd/build/xkcd.otf
+    install -Dm444 -t $out/share/fonts/truetype/ $out/xkcd-script/font/xkcd-script.ttf
 
-    install -Dm444 -t $out/share/fonts/opentype/ xkcd/build/xkcd.otf
-    install -Dm444 -t $out/share/fonts/truetype/ xkcd-script/font/xkcd-script.ttf
-
-    # remove unrelated files
-    for f in * .*; do
-      case "$f" in
-        share|.|..) ;;
-        *) rm -rf "$f" ;;
-      esac
-    done
-
-    popd
+    shopt -s extglob dotglob
+    rm -rf $out/!(share)
+    shopt -u extglob dotglob
   '';
   sha256 = "sha256-ITsJPs+ZXwUWYe2AmwyVZib8RV7bpiWHOUD8qEZRHHY=";
 
