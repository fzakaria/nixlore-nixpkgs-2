From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: 4.4 -> 4.4.1
Date: Sat, 11 Sep 2021 16:42:57 +0000
Message-ID: <137401.patch.9d89568fc00a@nixpkgs.nixlore.dev>
In-Reply-To: <137401@nixpkgs.nixlore.dev>
References: <137401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137401/commits/9d89568fc00aaf1ac70715470f17be13196222b7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ccache/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index 3b1b54e6547a..a47c0d7eadcf 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , substituteAll
 , binutils
+, coreutils
 , asciidoctor
 , cmake
 , perl
@@ -14,13 +15,13 @@
 
 let ccache = stdenv.mkDerivation rec {
   pname = "ccache";
-  version = "4.4";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-ZewR1srksfKCxehhAg3i8m+0OvmOSF+24njbtcc1GQY=";
+    hash = "sha256-zsJoaaxYVV78vsxq2nbOh9ZAU1giKp8Kh6qJFL120CQ=";
   };
 
   outputs = [ "out" "man" ];
@@ -36,6 +37,11 @@ let ccache = stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace test/suites/basedir.bash \
+       --replace "/bin/pwd" "${coreutils}/bin/pwd"
+  '';
+
   nativeBuildInputs = [ asciidoctor cmake perl ];
   buildInputs = [ zstd ];
 
