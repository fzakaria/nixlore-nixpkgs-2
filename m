From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 22 Oct 2021 22:08:15 +0000
Message-ID: <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
In-Reply-To: <142609@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609/commits/9d03ddeca9a4b3bd02e6e651de00c3380d18acd4
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
index 9c70b9669a38..abae39aff062 100644
--- a/pkgs/development/python-modules/pytm/default.nix
+++ b/pkgs/development/python-modules/pytm/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "izar";
-    repo = "${pname}";
+    repo = pname;
     rev = "v${version}";
     sha256 = "1bx4s9a5kdyr2xvpw0smmh7zi9w38891yfqzdj1bmnsjl57x6qrg";
   };
@@ -25,10 +25,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytm" ];
 
-  meta = {
+  meta = with lib; {
     description = "A Pythonic framework for threat modeling";
     homepage = "https://owasp.org/www-project-pytm/";
-    license = with lib.licenses; [ capec mit ];
-    maintainers = with lib.maintainers; [ wamserma ];
+    license = with licenses; [ capec mit ];
+    maintainers = with maintainers; [ wamserma ];
   };
 }
