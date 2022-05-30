From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fonts: also remove hidden files
Date: Mon, 30 May 2022 20:03:15 +0000
Message-ID: <175516.patch.2b14b4e2d532@nixpkgs.nixlore.dev>
In-Reply-To: <175516@nixpkgs.nixlore.dev>
References: <175516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175516/commits/2b14b4e2d53238698fcaf3d8d5acb4f78b71b21c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b9c64625335c7e1c4c3b7d7bab34aaf706d9ed4)
---
 pkgs/data/fonts/camingo-code/default.nix            | 4 ++--
 pkgs/data/fonts/gdouros/default.nix                 | 4 ++--
 pkgs/data/fonts/hannom/default.nix                  | 3 +++
 pkgs/data/fonts/helvetica-neue-lt-std/default.nix   | 4 ++--
 pkgs/data/fonts/kochi-substitute-naga10/default.nix | 6 +++---
 pkgs/data/fonts/liberastika/default.nix             | 4 ++--
 6 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/data/fonts/camingo-code/default.nix b/pkgs/data/fonts/camingo-code/default.nix
index 0698fa54c288..626ff9f1c0a2 100644
--- a/pkgs/data/fonts/camingo-code/default.nix
+++ b/pkgs/data/fonts/camingo-code/default.nix
@@ -9,9 +9,9 @@ in fetchzip rec {
   postFetch = ''
     install -Dm644 $out/camingo-code/*.ttf -t $out/share/fonts/truetype
     install -Dm644 $out/camingo-code/*.txt -t $out/share/doc/${name}
-    shopt -s extglob
+    shopt -s extglob dotglob
     rm -rf $out/!(share)
-    shopt -u extglob
+    shopt -u extglob dotglob
   '';
   sha256 = "sha256-/vDNuR034stmiCZ9jUH5DlTQJn0WccLY5treoziXOJo=";
 
diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
index 458bdf3702ef..171520e3d12f 100644
--- a/pkgs/data/fonts/gdouros/default.nix
+++ b/pkgs/data/fonts/gdouros/default.nix
@@ -22,9 +22,9 @@ let
       mv $out/*.otf                -t "$out/share/fonts/opentype"
       mv $out/*.{odt,ods,pdf,xlsx}       -t "$out/share/doc/${name_}"  || true  # install docs if any
       find $out -type d -empty -delete
-      shopt -s extglob
+      shopt -s extglob dotglob
       rm -rf $out/!(share)
-      shopt -u extglob
+      shopt -u extglob dotglob
     '';
     inherit sha256;
 
diff --git a/pkgs/data/fonts/hannom/default.nix b/pkgs/data/fonts/hannom/default.nix
index 723d75f2cdff..fa586caa79cc 100644
--- a/pkgs/data/fonts/hannom/default.nix
+++ b/pkgs/data/fonts/hannom/default.nix
@@ -12,6 +12,9 @@ in fetchzip {
   postFetch = ''
     mkdir -p $out/share/fonts/truetype
     mv $out/*.ttf -t $out/share/fonts/truetype
+    shopt -s extglob dotglob
+    rm -rf $out/!(share)
+    shopt -u extglob dotglob
   '';
 
   sha256 = "sha256-zOYJxEHl4KM0ncVQDBs9+e3z8DxzF2ef3pRj0OVSuUo=";
diff --git a/pkgs/data/fonts/helvetica-neue-lt-std/default.nix b/pkgs/data/fonts/helvetica-neue-lt-std/default.nix
index 904b7216f7a6..7e69ff70d625 100644
--- a/pkgs/data/fonts/helvetica-neue-lt-std/default.nix
+++ b/pkgs/data/fonts/helvetica-neue-lt-std/default.nix
@@ -12,9 +12,9 @@ in fetchzip {
   postFetch = ''
     mkdir -p $out/share/fonts
     install -Dm644 $out/'Helvetica Neue LT Std'/*.otf -t $out/share/fonts/opentype
-    shopt -s extglob
+    shopt -s extglob dotglob
     rm -rf $out/!(share)
-    shopt -u extglob
+    shopt -u extglob dotglob
   '';
 
   sha256 = "sha256-gM/QXrKI2xrrCBYt4R+Fk5Tj0AIkrnCP/pwgh0A/MyI=";
diff --git a/pkgs/data/fonts/kochi-substitute-naga10/default.nix b/pkgs/data/fonts/kochi-substitute-naga10/default.nix
index fca60ec13909..63ca3cf3e432 100644
--- a/pkgs/data/fonts/kochi-substitute-naga10/default.nix
+++ b/pkgs/data/fonts/kochi-substitute-naga10/default.nix
@@ -13,12 +13,12 @@ fetchzip {
     mkdir -p $out/share/fonts/truetype
     mv $out/*/kochi-gothic-subst.ttf $out/share/fonts/truetype/kochi-gothic-subst-naga10.ttf
     mv $out/*/kochi-mincho-subst.ttf $out/share/fonts/truetype/kochi-mincho-subst-naga10.ttf
-    shopt -s extglob
+    shopt -s extglob dotglob
     rm -rf $out/!(share)
-    shopt -u extglob
+    shopt -u extglob dotglob
   '';
 
-  sha256 = "1bjb5cr3wf3d5y7xj1ly2mkv4ndwvg615rb1ql6lsqc2icjxk7j9";
+  sha256 = "sha256-SZ7ZJYuCYU0NxWHlEszbvFmyZxWeBtmPL204PjIrS64=";
 
   meta = {
     description = "Japanese font, non-free replacement for MS Gothic and MS Mincho";
diff --git a/pkgs/data/fonts/liberastika/default.nix b/pkgs/data/fonts/liberastika/default.nix
index 4190bc30a90f..26420ab9e6ed 100644
--- a/pkgs/data/fonts/liberastika/default.nix
+++ b/pkgs/data/fonts/liberastika/default.nix
@@ -12,9 +12,9 @@ in fetchzip rec {
   postFetch = ''
     mkdir -p $out/share/fonts
     install -Dm644 $out/*.ttf -t $out/share/fonts/truetype
-    shopt -s extglob
+    shopt -s extglob dotglob
     rm -rf $out/!(share)
-    shopt -u extglob
+    shopt -u extglob dotglob
   '';
 
   sha256 = "sha256-1hoETOjPRUIzzM+NUR+g/Ph16jXmH2ARSlZHjgEwoeM=";
