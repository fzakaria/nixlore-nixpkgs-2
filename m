From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libelf: disable parallel installs
Date: Mon, 27 Mar 2023 09:11:14 +0000
Message-ID: <223364.patch.5fb0535e0368@nixpkgs.nixlore.dev>
In-Reply-To: <223364@nixpkgs.nixlore.dev>
References: <223364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223364/commits/5fb0535e036861b3c485b010d90d970aa7003b6e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change parallel installs sometimes fails as:

    installing
    install flags: -j16
    bash ./mkinstalldirs ...-libelf-0.8.13/lib/pkgconfig
    making install in lib
    make[1]: Entering directory '/build/libelf-0.8.13/lib'
    dirs="...-libelf-0.8.13/lib ...-libelf-0.8.13/include ...-libelf-0.8.13/include/libelf"; for dir in $dirs; do \
        bash ../mkinstalldirs $dir; \
    done
    mkdir ...-libelf-0.8.13/lib
    mkdir ...-libelf-0.8.13/lib
    mkdir: cannot create directory '...-libelf-0.8.13/lib': File exists
    mkdir ...-libelf-0.8.13/lib/pkgconfig
    make: *** [Makefile:85: install-local] Error 1 shuffle=2796832402
    make: *** Waiting for unfinished jobs....
---
 pkgs/development/libraries/libelf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index 4002146d4d5c..3302d127d4d3 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
   ];
 
   enableParallelBuilding = true;
+  # Lacks dependencies:
+  #   mkdir ...-libelf-0.8.13/lib
+  #   mkdir ...-libelf-0.8.13/lib
+  # mkdir: cannot create directory '...-libelf-0.8.13/lib': File exists
+  enableParallelInstalling = false;
 
   doCheck = true;
 
