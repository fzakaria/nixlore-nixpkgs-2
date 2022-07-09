From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sgrep: add smoke test
Date: Sat, 09 Jul 2022 16:50:24 +0000
Message-ID: <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
In-Reply-To: <180874@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874/commits/37681056c20e48fdbca2e0c4701fe4d09d2afbc6
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/sgrep/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
index d7dc04645c33..f3d23d166696 100644
--- a/pkgs/tools/text/sgrep/default.nix
+++ b/pkgs/tools/text/sgrep/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lib, m4, makeWrapper }:
+{ stdenv, sgrep, fetchurl, runCommand, lib, m4, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "sgrep";
@@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath [ m4 ]}
   '';
 
+  passthru.tests.smokeTest = runCommand "test-sgrep" { } ''
+    expr='"<foo>" __ "</foo>"'
+    data="<foo>1</foo><bar>2</bar>"
+    ${sgrep}/bin/sgrep "$expr" <<<$data >$out
+    read result <$out
+    [[ $result = 1 ]]
+  '';
+
   meta = with lib; {
     homepage = "https://www.cs.helsinki.fi/u/jjaakkol/sgrep.html";
     description = "A grep for structured text formats such as XML";
