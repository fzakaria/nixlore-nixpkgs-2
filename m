From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texlive.combine: use separate derivation for info and man pages
Date: Tue, 13 Apr 2021 19:52:21 +0000
Message-ID: <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362/commits/40a8b1a8053e049ff224c701ad5d763135d7b965
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/combine.nix | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 2f18214134b3..03b256dc1836 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -44,28 +44,35 @@ let
     name = "${name}-texmf";
 
     paths = pkgList.nonbin;
-    extraPrefix = "/share/texmf";
 
     nativeBuildInputs = [ perl bin.core.out ];
 
-    postBuild =
+    postBuild = # generate ls-R database
     ''
-      # generate ls-R database
       perl -I "${bin.core.out}/share/texmf-dist/scripts/texlive" \
-        -- "$out/share/texmf/scripts/texlive/mktexlsr.pl" --sort "$out/share/texmf"
-      # link info and man pages
-      for d in {info,man}; do
-        [[ -e "$out/share/texmf/doc/$d" ]] && ln -s "texmf/doc/$d" "$out/share/$d"
-      done
+        -- "$out/scripts/texlive/mktexlsr.pl" --sort "$out"
     '';
   }).overrideAttrs (_: { allowSubstitutes = true; });
 
+  # expose info and man pages in usual /share/{info,man} location
+  doc = buildEnv {
+    name = "${name}-doc";
+
+    paths = [ (texmf.outPath + "/doc") ];
+    extraPrefix = "/share";
+
+    pathsToLink = [
+      "/info"
+      "/man"
+    ];
+  };
+
 in (buildEnv {
 
   inherit name;
 
   ignoreCollisions = false;
-  paths = pkgList.bin ++ [ texmf ];
+  paths = pkgList.bin ++ [ doc ];
   pathsToLink = [
     "/"
     "/bin" # ensure these are writeable directories
@@ -78,7 +85,7 @@ in (buildEnv {
   passthru.packages = pkgList.all;
 
   postBuild = ''
-    TEXMFDIST="${texmf}/share/texmf"
+    TEXMFDIST="${texmf}"
     export PATH="$out/bin:$PATH"
     export PERL5LIB="$TEXMFDIST/scripts/texlive:${bin.core.out}/share/texmf-dist/scripts/texlive"
     TEXMFSYSCONFIG="$out/share/texmf-config"
