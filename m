From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/nfstrace/default.nix
Date: Thu, 18 Nov 2021 08:20:47 +0000
Message-ID: <146469.patch.568e4f57cee2@nixpkgs.nixlore.dev>
In-Reply-To: <146469@nixpkgs.nixlore.dev>
References: <146469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146469/commits/568e4f57cee2cef45230224efd0869e999f515df
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/nfstrace/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/nfstrace/default.nix b/pkgs/tools/networking/nfstrace/default.nix
index ac9af8e9816c..7e2b938e4c8b 100644
--- a/pkgs/tools/networking/nfstrace/default.nix
+++ b/pkgs/tools/networking/nfstrace/default.nix
@@ -33,10 +33,9 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
+   # -Wall -Wextra -Werror fails on clang and newer gcc
     substituteInPlace CMakeLists.txt \
-      --replace "-Wno-braced-scalar-init" ""
-    # -Wall -Wextra -Werror fails on clang and newer gcc
-    substituteInPlace CMakeLists.txt \
+      --replace "-Wno-braced-scalar-init" "" \
       --replace "-Werror" ""
   '';
 
