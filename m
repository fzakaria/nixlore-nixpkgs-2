From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] noto-fonts: split out croscore
Date: Tue, 26 Apr 2022 01:50:35 +0000
Message-ID: <170355.patch.2e65d949908f@nixpkgs.nixlore.dev>
In-Reply-To: <170355@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355/commits/2e65d949908f3df63d7abfa07f9101f33971176c
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/noto-fonts/analyze_scan.py |  6 +++++-
 pkgs/data/fonts/noto-fonts/default.nix     | 11 +++++++++--
 pkgs/top-level/all-packages.nix            |  5 +++--
 3 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/noto-fonts/analyze_scan.py b/pkgs/data/fonts/noto-fonts/analyze_scan.py
index ffd31f614885..53007aedb974 100644
--- a/pkgs/data/fonts/noto-fonts/analyze_scan.py
+++ b/pkgs/data/fonts/noto-fonts/analyze_scan.py
@@ -35,7 +35,11 @@ blacklist = [
   r"\./unhinted/(slim-)?variable-ttf/NotoSansHanifiRohingya-VF\.ttf",
   # duplicate fonts in NotoSansTifinagh
   # https://github.com/googlefonts/noto-fonts/issues/2326
-  r"\./unhinted/otf/NotoSansTifinagh/NotoSansTifinagh[A-Z].*\.otf"
+  r"\./unhinted/otf/NotoSansTifinagh/NotoSansTifinagh[A-Z].*\.otf",
+  # croscore fonts, packaged separately
+  r"\./unhinted/otf/Arimo/.*",
+  r"\./unhinted/otf/Cousine/.*",
+  r"\./unhinted/otf/Tinos/.*"
 ]
 
 blacklist = list(map(re.compile, blacklist))
diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
index 3f4f8c0cfae5..24cc9189153f 100644
--- a/pkgs/data/fonts/noto-fonts/default.nix
+++ b/pkgs/data/fonts/noto-fonts/default.nix
@@ -36,7 +36,7 @@ let
 
       nativeBuildInputs = [ buildPackages.fontconfig.bin buildPackages.python3 ];
 
-      outputs = [ "out" "extra" ];
+      outputs = [ "out" "extra" "croscore" ];
 
       installPhase = ''
         fc-scan ./unhinted -f '"%{fullname[0]}","%{file}"\n' > scan.csv
@@ -49,6 +49,10 @@ let
         while read p; do
           install -m444 -Dt $extra_ttf "$p"
         done <noto_extra_list.txt
+        local croscore_ttf=$croscore/share/fonts/google-croscore
+        install -m444 -Dt $croscore_ttf ./unhinted/otf/Arimo/*
+        install -m444 -Dt $croscore_ttf ./unhinted/otf/Cousine/*
+        install -m444 -Dt $croscore_ttf ./unhinted/otf/Tinos/*
       '';
 
       meta = with lib; {
@@ -69,7 +73,7 @@ let
           noto-fonts contains Regular, Bold, and Light weights and Italic style,
           and noto-fonts-extra contains the rest.
 
-          This package also includes the Arimo, Cousine, and Tinos fonts.
+          This package also outputs croscore-fonts which includes the Arimo, Cousine, and Tinos fonts.
         '';
         license = licenses.ofl;
         platforms = platforms.all;
@@ -123,6 +127,9 @@ in
 {
   noto-fonts = noto-pkg.out;
   noto-fonts-extra = noto-pkg.extra;
+  croscore-fonts = noto-pkg.croscore;
+  # TODO for croscore: use more recent VF versions from
+  # https://github.com/googlefonts/Arimo and similar repos
 
   noto-fonts-cjk-sans = mkNotoCJK {
     typeface = "Sans";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0506d021856..6ef778641848 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24444,11 +24444,12 @@ with pkgs;
 
   inherit (callPackages ../data/fonts/noto-fonts {})
     noto-fonts
+    noto-fonts-extra
+    croscore-fonts
     noto-fonts-cjk-sans
     noto-fonts-cjk-serif
     noto-fonts-emoji
-    noto-fonts-emoji-blob-bin
-    noto-fonts-extra;
+    noto-fonts-emoji-blob-bin;
 
   nuclear = callPackage ../applications/audio/nuclear { };
 
