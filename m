From: "Robbert Gurdeep Singh" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] languagetool: add preInstall and postInstall runhooks
Date: Sun, 25 Apr 2021 13:34:52 +0000
Message-ID: <120598.patch.ed85d8cdfb70@nixpkgs.nixlore.dev>
In-Reply-To: <120598@nixpkgs.nixlore.dev>
References: <120598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120598/commits/ed85d8cdfb705f8f1d350bdc6f51e0dfbca2015d
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/languagetool/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
index 57c46aab3813..810e3feaa228 100644
--- a/pkgs/tools/text/languagetool/default.nix
+++ b/pkgs/tools/text/languagetool/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ jre ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share
     mv -- * $out/share/
 
@@ -22,6 +24,8 @@ stdenv.mkDerivation rec {
 
     makeWrapper ${jre}/bin/java $out/bin/languagetool-http-server \
       --add-flags "-cp $out/share/languagetool-server.jar org.languagetool.server.HTTPServer"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
