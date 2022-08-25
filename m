From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimeo: 2021.11 -> 2022.7
Date: Thu, 25 Aug 2022 06:49:47 +0000
Message-ID: <188255.patch.f55e075a2365@nixpkgs.nixlore.dev>
In-Reply-To: <188255@nixpkgs.nixlore.dev>
References: <188255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188255/commits/f55e075a2365c2b681cf47fc4f4b0378ae12180e
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make license field more specific.
---
 pkgs/tools/misc/mimeo/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/mimeo/default.nix b/pkgs/tools/misc/mimeo/default.nix
index 46e0ce92809a..3888c17da14b 100644
--- a/pkgs/tools/misc/mimeo/default.nix
+++ b/pkgs/tools/misc/mimeo/default.nix
@@ -1,12 +1,13 @@
 { lib, fetchurl, desktop-file-utils, file, python3Packages }:
 
-python3Packages.buildPythonApplication rec {
+let version = "2022.7";
+in python3Packages.buildPythonApplication {
   pname = "mimeo";
-  version = "2021.11";
+  inherit version;
 
   src = fetchurl {
-    url = "https://xyne.dev/projects/mimeo/src/${pname}-${version}.tar.xz";
-    sha256 = "1fi8svn4hg2hmvv28j026sks1hc0v8wh974g7ixcwfcg2xda6c4p";
+    url = "https://xyne.dev/projects/mimeo/src/mimeo-${version}.tar.xz";
+    hash = "sha256-xzWPMtlKj35mkE04jcGalbf/94qEOOUi9pvZgSPgdj8=";
   };
 
   buildInputs = [ file desktop-file-utils ];
@@ -31,7 +32,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Open files by MIME-type or file name using regular expressions";
     homepage = "https://xyne.dev/projects/mimeo/";
-    license = [ licenses.gpl2 ];
+    license = [ licenses.gpl2Only ];
     maintainers = [ maintainers.rycee ];
     platforms = platforms.unix;
   };
