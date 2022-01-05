From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Clean weird quotation
Date: Wed, 05 Jan 2022 03:23:36 +0000
Message-ID: <153542.patch.37f2a7a020d4@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542/commits/37f2a7a020d40590b40a8fbd77f76cec839046ff
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index ab15c996e656..da81b571fea7 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -191,12 +191,12 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
-    while IFS= read -r -d ''$'\0' i; do
+    while IFS= read -r -d $'\0' i; do
       if ! isELF "$i"; then continue; fi
       echo "patching $i..."
       if [[ ! $i =~ \.so ]]; then
         patchelf \
-          --set-interpreter "''$(cat $NIX_CC/nix-support/dynamic-linker)" $i
+          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $i
       fi
       if [[ $i =~ libcudart ]]; then
         patchelf --remove-rpath $i
