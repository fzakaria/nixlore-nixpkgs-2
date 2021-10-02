From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpl: remove superfluous let in
Date: Sat, 02 Oct 2021 23:23:46 +0000
Message-ID: <140332.patch.376687365050@nixpkgs.nixlore.dev>
In-Reply-To: <140332@nixpkgs.nixlore.dev>
References: <140332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140332/commits/376687365050b4cd7fb72151a527c99d135725bc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/rpl/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
index ee2fcd72ca9a..1677e9c3f962 100644
--- a/pkgs/tools/text/rpl/default.nix
+++ b/pkgs/tools/text/rpl/default.nix
@@ -1,10 +1,5 @@
 { lib, fetchFromGitHub, python3Packages }:
 
-let
-  rev = "4467bd46a7a798f738247a7f090c1505176bd597";
-  sha256 = "0yf3pc3fws4nnh4nd8d3jpglmsyi69d17qqgpcnkpqca5l4cd25w";
-in
-
 python3Packages.buildPythonApplication rec {
   pname = "rpl";
   version = "1.10";
@@ -14,9 +9,10 @@ python3Packages.buildPythonApplication rec {
 
 
   src = fetchFromGitHub {
-    owner  = "rrthomas";
-    repo   = "rpl";
-    inherit rev sha256;
+    owner = "rrthomas";
+    repo = "rpl";
+    rev = "4467bd46a7a798f738247a7f090c1505176bd597";
+    sha256 = "0yf3pc3fws4nnh4nd8d3jpglmsyi69d17qqgpcnkpqca5l4cd25w";
   };
 
   patches = [
