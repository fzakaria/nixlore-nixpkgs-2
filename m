From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] made sure that paths are correct
Date: Sun, 14 Mar 2021 17:54:50 +0000
Message-ID: <116334.patch.a3c77038f945@nixpkgs.nixlore.dev>
In-Reply-To: <116334@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334/commits/a3c77038f945d8b6f861427c568af08364d74fce
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/grakn/grakn.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
index 706a2d983f17..11fbf420f33e 100644
--- a/pkgs/servers/grakn/grakn.nix
+++ b/pkgs/servers/grakn/grakn.nix
@@ -1,12 +1,12 @@
-{ lib, stdenv, openjdk, fetchTarball }:
+{ lib, stdenv, openjdk, fetchurl }:
 
 stdenv.mkDerivation rec {
     pname = "grakn";
     version = "1.8.4";
 
-    linux_src = fetchTarball {
+    src = fetchurl {
         url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-linux-2.0.0-alpha-9.tar.gz";
-        sha3 = "813dce8b2e3eccc81430dfd7f6825597af46450f";
+        sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
     };
 
     buildDepends = [ openjdk ];
@@ -21,9 +21,7 @@ stdenv.mkDerivation rec {
             complex networks of data as one body of knowledge.
         '';
         homepage = "https://www.grakn.ai/";
-        #changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}";
         license = licenses.gpl3Plus;
-        #maintainers = [ maintainers.eelco ];
         platforms = platforms.all;
     };
 }
