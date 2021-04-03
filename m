From: "Amir Ahmad" <amir@kodabyte.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gibo: 1.0.6 -> 2.2.4
Date: Sat, 03 Apr 2021 05:23:35 +0000
Message-ID: <118380.patch.10d036c9362c@nixpkgs.nixlore.dev>
In-Reply-To: <118380@nixpkgs.nixlore.dev>
References: <118380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118380/commits/10d036c9362c1562eef745895190cd55e4aec895
X-GitHub-Login: Amir-Ahmad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gibo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/gibo/default.nix b/pkgs/tools/misc/gibo/default.nix
index 70d0eb19ca85..5f14a45f3c12 100644
--- a/pkgs/tools/misc/gibo/default.nix
+++ b/pkgs/tools/misc/gibo/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gibo";
-  version = "1.0.6";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "simonwhitaker";
     repo = "gibo";
     rev = version;
-    sha256 = "07j3sv9ar9l074krajw8nfmsfmdp836irsbd053dbqk2v880gfm6";
+    sha256 = "0d3596yfyic6sarny23aw4yrb6gr7adpiw5cxx20fqj7xpw72m7a";
   };
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin $out/share/bash-completion/completions
     cp gibo $out/bin
-    cp gibo-completion.bash $out/share/bash-completion/completions
+    cp shell-completions/gibo-completion.bash $out/share/bash-completion/completions
 
     sed -e 's|\<git |${git}/bin/git |g' \
         -e 's|\<basename |${coreutils}/bin/basename |g' \
