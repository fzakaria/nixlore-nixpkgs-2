From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] ammonite: move scala_2_* to nativeBuildInputs
Date: Mon, 22 Feb 2021 01:08:24 +0000
Message-ID: <113967.patch.009eaffd904f@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/009eaffd904f497e6c6f7e19d0986c3d9dadd29e
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index ac7e7b9fa039..253cda64be98 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -52,7 +52,7 @@ let
         sha256 = "06afx4gp5gwm8j9a6whj6h67rf00krn5vwp3xs0dzcpdhybjq2qh";
       };
 
-      nativeBuildInputs = [ zip gnused ];
+      nativeBuildInputs = [ zip gnused scala ];
       postPatch = ''
         substituteInPlace terminal/src/main/scala/ammonite/terminal/Utils.scala \
           --replace '"/usr/bin/tput"'                                 '"${ncurses}/bin/tput"'   \
@@ -61,7 +61,7 @@ let
       '';
 
       buildPhase = ''
-        ${scala}/bin/scalac \
+        scalac \
           -d ammonite_${scala.version}-${version}.jar \
           -cp ${lib.concatStringsSep ":" deps} \
           $(find . -type f -regex '.*\.\(scala\|java\)$' | egrep -v '/test/|/out/|/readme/' | ${filterSourceDirs} ${scala.version}) \
