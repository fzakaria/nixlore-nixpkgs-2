From: "whyvert" <91154413+whyvert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gibo: 1.0.6 -> 2.2.8
Date: Wed, 24 May 2023 15:36:57 +0000
Message-ID: <233840.patch.8a3fe615f075@nixpkgs.nixlore.dev>
In-Reply-To: <233840@nixpkgs.nixlore.dev>
References: <233840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233840/commits/8a3fe615f0759d3b811c931c1d8afb44e55b0713
X-GitHub-Login: sepia16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gibo/default.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/gibo/default.nix b/pkgs/tools/misc/gibo/default.nix
index 6ee4698d750c..edaa7e3a2baa 100644
--- a/pkgs/tools/misc/gibo/default.nix
+++ b/pkgs/tools/misc/gibo/default.nix
@@ -1,32 +1,35 @@
-{ lib, stdenv, fetchFromGitHub, coreutils, findutils, git }:
+{ lib, stdenv, fetchFromGitHub, coreutils, findutils, git, installShellFiles }:
 
 stdenv.mkDerivation rec {
   pname = "gibo";
-  version = "1.0.6";
+  version = "2.2.8";
 
   src = fetchFromGitHub {
     owner = "simonwhitaker";
     repo = "gibo";
     rev = version;
-    sha256 = "07j3sv9ar9l074krajw8nfmsfmdp836irsbd053dbqk2v880gfm6";
+    hash = "sha256-8Bqb1mz5C3F7EjfNfsyUwqDHnZhRH9SqW5HLA7IR6fQ=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   installPhase = ''
-    mkdir -p $out/bin $out/share/bash-completion/completions
+    mkdir -p $out/bin
     cp gibo $out/bin
-    cp gibo-completion.bash $out/share/bash-completion/completions
+    installShellCompletion shell-completions/*.{bash,zsh,fish}
 
-    sed -e 's|\<git |${git}/bin/git |g' \
+    find $out/ -type f -exec sed \
+        -e 's|\<git |${git}/bin/git |g' \
         -e 's|\<basename |${coreutils}/bin/basename |g' \
-        -i "$out/bin/gibo"
-    sed -e 's|\<find |${findutils}/bin/find |g' \
-        -i "$out/share/bash-completion/completions/gibo-completion.bash"
+        -e 's|\<find |${findutils}/bin/find |g' \
+        -i {} \;
   '';
 
-  meta = {
+  meta = with lib; {
     homepage = "https://github.com/simonwhitaker/gibo";
-    license = lib.licenses.publicDomain;
+    license = licenses.unlicense;
     description = "A shell script for easily accessing gitignore boilerplates";
-    platforms = lib.platforms.unix;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ whyvert ];
   };
 }
