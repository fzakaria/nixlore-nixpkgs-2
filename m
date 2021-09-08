From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/networking/p2p/tremc/default.nix
Date: Wed, 08 Sep 2021 14:19:12 +0000
Message-ID: <137107.patch.17516c6c130e@nixpkgs.nixlore.dev>
In-Reply-To: <137107@nixpkgs.nixlore.dev>
References: <137107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137107/commits/17516c6c130eb0f877c55a4fdff91b875b1a3b5b
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tremc/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index 953250d47451..3db7345fdec0 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -23,13 +23,11 @@ python3Packages.buildPythonApplication rec {
 
   patches = [
     # Remove when version >0.9.2 is released
-    (
-      fetchpatch {
-        url = "https://github.com/tremc/tremc/pull/61/commits/bdffff2bd76186a4e3488b83f719fc7f7e3362b6.patch";
-        sha256 = "1zip2skh22v0yyv2hmszxn5jshp9m1jpw0fsyfvmqfxzq7m3czy5";
-        name = "replace-decodestring-with-decodebytes.patch";
-      }
-    )
+    (fetchpatch {
+      url = "https://github.com/tremc/tremc/pull/61/commits/bdffff2bd76186a4e3488b83f719fc7f7e3362b6.patch";
+      sha256 = "1zip2skh22v0yyv2hmszxn5jshp9m1jpw0fsyfvmqfxzq7m3czy5";
+      name = "replace-decodestring-with-decodebytes.patch";
+    })
   ];
 
   buildInputs = with python3Packages; [
