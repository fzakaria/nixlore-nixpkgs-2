From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] texlive: improve reproducibility
Date: Mon, 20 Mar 2023 06:47:19 +0000
Message-ID: <222142.patch.03da27b4fc91@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142/commits/03da27b4fc9126abe6a8b06f3b276e54ce5f0df9
X-GitHub-Login: apfelkuchen6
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
index eaa9d906128e..03a38b4cc9ef 100644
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
