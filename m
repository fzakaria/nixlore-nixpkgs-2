From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgweb: 0.11.7 -> 0.11.11
Date: Sun, 05 Jun 2022 20:16:38 +0000
Message-ID: <176466.patch.de3d504a2365@nixpkgs.nixlore.dev>
In-Reply-To: <176466@nixpkgs.nixlore.dev>
References: <176466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176466/commits/de3d504a236528e02d9ba381bd8c5e6adfe4ee7f
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/pgweb/default.nix          | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/database/pgweb/default.nix b/pkgs/development/tools/database/pgweb/default.nix
index de9d0847f8b6..28dd876b12b1 100644
--- a/pkgs/development/tools/database/pgweb/default.nix
+++ b/pkgs/development/tools/database/pgweb/default.nix
@@ -1,17 +1,25 @@
-{ buildGoPackage, fetchFromGitHub, lib }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "pgweb";
-  version = "0.11.7";
+  version = "0.11.11";
 
   src = fetchFromGitHub {
     owner = "sosedoff";
-    repo = pname;
+    repo = "pgweb";
     rev = "v${version}";
-    sha256 = "1df3vixxca80i040apbim80nqni94q882ykn3cglyccyl0iz59ix";
+    sha256 = "sha256-oKUmBrGxExppJ5y4fZOmMOT5XDMsyMvtE9czotdlMPM=";
   };
 
-  goPackagePath = "github.com/sosedoff/pgweb";
+  vendorSha256 = "sha256-Svy0aZKOGL0vrT058szlpS5t7NvzcyRCHRksdmdkckI=";
+
+  ldflags = [ "-s" "-w" ];
+
+  # Tests depend on a PostgreSQL service.
+  doCheck = false;
 
   meta = with lib; {
     description = "A web-based database browser for PostgreSQL";
@@ -19,7 +27,8 @@ buildGoPackage rec {
       A simple postgres browser that runs as a web server. You can view data,
       run queries and examine tables and indexes.
     '';
-    homepage = "https://sosedoff.github.io/pgweb/";
+    homepage = "https://sosedoff.github.io/pgweb";
+    changelog = "https://github.com/sosedoff/pgweb/releases/tag/${src.rev}";
     license = licenses.mit;
     maintainers = with maintainers; [ zupo ];
   };
