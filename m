From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] liberastika: fix build
Date: Mon, 30 May 2022 20:03:12 +0000
Message-ID: <175516.patch.245f397b589b@nixpkgs.nixlore.dev>
In-Reply-To: <175516@nixpkgs.nixlore.dev>
References: <175516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175516/commits/245f397b589b3aeecbeafc6d15caf66e575ee999
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash changed due to no doc dir anymore

(cherry picked from commit 23bf61ff69be5ec2c513c61fd5448efe72f0bce8)
---
 pkgs/data/fonts/liberastika/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/liberastika/default.nix b/pkgs/data/fonts/liberastika/default.nix
index c42bc9f75632..4190bc30a90f 100644
--- a/pkgs/data/fonts/liberastika/default.nix
+++ b/pkgs/data/fonts/liberastika/default.nix
@@ -7,13 +7,17 @@ in fetchzip rec {
 
   url = "mirror://sourceforge/project/lib-ka/liberastika-ttf-${version}.zip";
 
+  stripRoot = false;
+
   postFetch = ''
-    mkdir -p $out/share/{doc,fonts}
-    unzip -j $downloadedFile \*.ttf                           -d $out/share/fonts/truetype
-    unzip -j $downloadedFile AUTHORS ChangeLog COPYING README -d "$out/share/doc/${name}"
+    mkdir -p $out/share/fonts
+    install -Dm644 $out/*.ttf -t $out/share/fonts/truetype
+    shopt -s extglob
+    rm -rf $out/!(share)
+    shopt -u extglob
   '';
 
-  sha256 = "1a9dvl1pzch2vh8sqyyn1d1wz4n624ffazl6hzlc3s5k5lzrb6jp";
+  sha256 = "sha256-1hoETOjPRUIzzM+NUR+g/Ph16jXmH2ARSlZHjgEwoeM=";
 
   meta = with lib; {
     description = "Liberation Sans fork with improved cyrillic support";
