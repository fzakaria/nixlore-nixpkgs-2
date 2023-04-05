From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: improve reproducibility
Date: Wed, 05 Apr 2023 18:36:23 +0000
Message-ID: <224855.patch.fbc69ad1983e@nixpkgs.nixlore.dev>
In-Reply-To: <224855@nixpkgs.nixlore.dev>
References: <224855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224855/commits/fbc69ad1983e0ecd2417613a0e2d4d3a65c1fefb
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dvilualatex format also needs to be (re)-created with faketime to avoid
embedded timestamps.

Fixes #209449.
---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 5681d2cd454e..1276157704c4 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -241,6 +241,10 @@ in (buildEnv {
     then
       faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luahbtex --output-directory="$TEXMFSYSVAR"/web2c/luahbtex -ini -jobname=lualatex -progname=lualatex lualatex.ini
     fi
+    if [[ -f "$TEXMFSYSVAR"/web2c/luatex/dvilualatex.fmt ]]
+    then
+      faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luatex --output-directory="$TEXMFSYSVAR"/web2c/luatex -ini -jobname=dvilualatex -progname=dvilualatex dvilualatex.ini
+    fi
 
     # Disable unavailable map files
     echo y | updmap --sys --syncwithtrees --force
