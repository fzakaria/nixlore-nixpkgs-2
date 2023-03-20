From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] texlive: switch mirrors
Date: Mon, 20 Mar 2023 06:47:18 +0000
Message-ID: <222142.patch.25b380aaa7eb@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142/commits/25b380aaa7eb0f9cdcd131f7f9078f6e021deca6
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftp.math.utah.edu is currently not syncing correctly and has apparently also
caused problems in the past, so let's just get rid of it now and hope that the
replacements turn out to be more reliable.
---
 pkgs/tools/typesetting/tex/texlive/bin.nix     | 4 ++--
 pkgs/tools/typesetting/tex/texlive/default.nix | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 3acc4404418a..e2b735159263 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -20,9 +20,9 @@ let
   common = {
     src = fetchurl {
       urls = [
+        "https://ftp.tu-chemnitz.de/pub/tug/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
+        "https://pi.kwarc.info/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
         "ftp://ftp.tug.org/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
-        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
-        "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
       ];
       hash = "sha256-OHiqDh7QMBwFOw4u5OmtmZxEE0X0iC55vdHI9M6eebk=";
     };
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 058c369eda71..cfb2d2128519 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -133,7 +133,8 @@ let
   # (https://tug.org/historic/).
   urlPrefixes = [
     # tlnet-final snapshot
-    #"http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${bin.texliveYear}/tlnet-final/archive"
+    #"https://pi.kwarc.info/historic/systems/texlive/${bin.texliveYear}/tlnet-final/archive"
+    #"https://ftp.tu-chemnitz.de/pub/tug/historic/systems/texlive/${bin.texliveYear}/tlnet-final/archive"
     #"ftp://tug.org/texlive/historic/${bin.texliveYear}/tlnet-final/archive"
 
     # Daily snapshots hosted by one of the texlive release managers
