From: "mexisme" <wildjim+dev@kiwinet.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump swagger-codegen version to 3.0.20
Date: Tue, 28 Jul 2020 10:26:55 +0000
Message-ID: <94068.patch.884fd8e9dc46@nixpkgs.nixlore.dev>
In-Reply-To: <94068@nixpkgs.nixlore.dev>
References: <94068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94068/commits/884fd8e9dc462d42ccd0f7dec1246d9a0fefc942
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/swagger-codegen/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/swagger-codegen/default.nix b/pkgs/tools/networking/swagger-codegen/default.nix
index ac4c1e24e3ba..3988fe8fd89c 100644
--- a/pkgs/tools/networking/swagger-codegen/default.nix
+++ b/pkgs/tools/networking/swagger-codegen/default.nix
@@ -1,18 +1,18 @@
 { stdenv, fetchurl, jre, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  version = "2.3.1";
-  pname = "swagger-codegen";
+  version = "3.0.20";
+  pname = "swagger-codegen-cli";
 
-  jarfilename = "${pname}-cli-${version}.jar";
+  jarfilename = "${pname}-${version}.jar";
 
   nativeBuildInputs = [
     makeWrapper
   ];
 
-  src = fetchurl {
-    url = "https://oss.sonatype.org/content/repositories/releases/io/swagger/${pname}-cli/${version}/${jarfilename}";
-    sha256 = "171qr0zx7i6cykv54vqjf3mplrf7w4a1fpq47wsj861lbf8xm322";
+  src = self.fetchurl {
+    url = "https://repo1.maven.org/maven2/io/swagger/codegen/v3/${pname}/${version}/${jarfilename}";
+    sha256 = "02jjxsg9lk5sp5052yzc9v3cvd6k3d7i475clvhsczswz1mmp08x";
   };
 
   phases = [ "installPhase" ];
