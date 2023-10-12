From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cowsql: unstable-2023-09-21 -> 0.15.2
Date: Thu, 12 Oct 2023 19:29:22 +0000
Message-ID: <260750.patch.1535a110c21a@nixpkgs.nixlore.dev>
In-Reply-To: <260750@nixpkgs.nixlore.dev>
References: <260750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260750/commits/1535a110c21a8846a30257e60a311aa64ff0c773
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cowsql/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/cowsql/package.nix b/pkgs/by-name/co/cowsql/package.nix
index f88c18521c99..09cd77c52ce7 100644
--- a/pkgs/by-name/co/cowsql/package.nix
+++ b/pkgs/by-name/co/cowsql/package.nix
@@ -7,18 +7,18 @@
 , raft-cowsql
 , sqlite
 , incus
-, unstableGitUpdater
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
   pname = "cowsql";
-  version = "unstable-2023-09-21";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "cowsql";
     repo = "cowsql";
-    rev = "b728f0a43b9ad416f9c5fa1fda8b205c7a469d80";
-    hash = "sha256-B4ORrsUTfk/7glSpDndw1fCfFmd72iFr+2Xm5CryeZQ=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+za3pIcV4BhoImKvJlKatCK372wL4OyPbApQvGxGGGk=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,9 @@ stdenv.mkDerivation rec {
       inherit incus;
     };
 
-    updateScript = unstableGitUpdater { };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
   };
 
   meta = with lib; {
