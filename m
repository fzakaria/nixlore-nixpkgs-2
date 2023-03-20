From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] texlive: generate context formats and "ls-R" files
Date: Mon, 20 Mar 2023 06:47:20 +0000
Message-ID: <222142.patch.7401e71d8c34@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142/commits/7401e71d8c3410063c804cf4fa3975f6e06aa677
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 03a38b4cc9ef..7b8fdd8cc5e8 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -302,7 +302,14 @@ in (buildEnv {
       # we intentionally don't use the scripts.lst-mechanism here since we don't want to strip the suffix or wrap the scripts here.
       # This block must be below bin.cleanBrokenLinks since this would remove the scripts (which don't have +x)
       ln -s $TEXMFDIST/scripts/context/lua/{context,mtxrun}.lua "$out"/bin
+
+      # generates the "ls-R replacements"
       mtxrun --generate
+      context --luatex --generate
+
+      # builds the formats
+      context --make
+      context --luatex --make
     fi
   '' +
   # Get rid of all log files. They are not needed, but take up space
