From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] perccli: 7.1910.00 -> 7.2110.00
Date: Sun, 04 Dec 2022 17:43:34 +0000
Message-ID: <204511.patch.a32a017575b3@nixpkgs.nixlore.dev>
In-Reply-To: <204511@nixpkgs.nixlore.dev>
References: <204511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204511/commits/a32a017575b3fd46bc3979ee084f04cab177faf3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 846af65f2732c83b03cd656d0ab510751d54f023)
---
 pkgs/tools/misc/perccli/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/perccli/default.nix b/pkgs/tools/misc/perccli/default.nix
index 517fffead533..fcb4f2725b84 100644
--- a/pkgs/tools/misc/perccli/default.nix
+++ b/pkgs/tools/misc/perccli/default.nix
@@ -3,13 +3,16 @@
 , fetchurl
 , rpmextract
 }:
+
 stdenvNoCC.mkDerivation rec {
   pname = "perccli";
-  version = "7.1910.00";
+  version = "7.2110.00";
 
   src = fetchurl {
-    url = "https://dl.dell.com/FOLDER07815522M/1/PERCCLI_${version}_A12_Linux.tar.gz";
-    sha256 = "sha256-Gt/kr5schR/IzFmnhXO57gjZpOJ9NSnPX/Sj7zo8Qjk=";
+    # On pkg update: manually adjust the version in the URL because of the different format.
+    url = "https://dl.dell.com/FOLDER09074160M/1/PERCCLI_7.211.0_Linux.tar.gz";
+    sha256 = "sha256-FQasejMVm80uliXOg/riGGwcsK0fSDGh1KYz9r34wBQ=";
+
     # Dell seems to block "uncommon" user-agents, such as Nixpkgs's custom one.
     # Sending no user-agent at all seems to be fine though.
     curlOptsList = [ "--user-agent" "" ];
@@ -19,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
 
   buildCommand = ''
     tar xf $src
-    rpmextract PERCCLI_*_Linux/perccli-*.noarch.rpm
+    rpmextract perccli-00${version}00.0000-1.noarch.rpm
     install -D ./opt/MegaRAID/perccli/perccli64 $out/bin/perccli64
     ln -s perccli64 $out/bin/perccli
 
