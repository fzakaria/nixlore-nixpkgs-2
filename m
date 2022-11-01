From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.combined.scheme-minimal: fix build
Date: Tue, 01 Nov 2022 07:43:38 +0000
Message-ID: <198892.patch.0e61b9ec6967@nixpkgs.nixlore.dev>
In-Reply-To: <198892@nixpkgs.nixlore.dev>
References: <198892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198892/commits/0e61b9ec6967197171ebe219d47b80fc9ee9a28c
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on #196435, fixing https://github.com/NixOS/nixpkgs/pull/196435#issuecomment-1296199290

Needed to make #198236 pass
---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 82af99c0a8ef..c14d8c9f3054 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -236,7 +236,7 @@ in (buildEnv {
       faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) tex -ini -jobname=tex -progname=tex tex.ini
       cd -
     fi
-    if [[ -d share/texmf-var/web2c/luahbtex ]]
+    if [[ -f share/texmf-var/web2c/luahbtex/lualatex.fmt ]]
     then
       cd share/texmf-var/web2c/luahbtex
       faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luahbtex -ini -jobname=lualatex -progname=lualatex lualatex.ini
