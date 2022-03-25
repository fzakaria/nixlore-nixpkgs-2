From: "Dave Syer" <david_syer@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Use rm -rf instead of rmdir
Date: Fri, 25 Mar 2022 10:19:30 +0000
Message-ID: <165751.patch.ffafd18f064e@nixpkgs.nixlore.dev>
In-Reply-To: <165751@nixpkgs.nixlore.dev>
References: <165751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165751/commits/ffafd18f064ef7c73e30f0144c4dd2f74191c8d1
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic defensive coding. There is no `tmp` directory in recent releases, so this
anticipated that change, and makes it easier to write an override.
---
 pkgs/development/tools/jbang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/jbang/default.nix b/pkgs/development/tools/jbang/default.nix
index 0bbd46b4294c..00f3dc59d614 100644
--- a/pkgs/development/tools/jbang/default.nix
+++ b/pkgs/development/tools/jbang/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     rm bin/jbang.{cmd,ps1}
-    rmdir tmp
+    rm -rf tmp
     cp -r . $out
     wrapProgram $out/bin/jbang \
       --set JAVA_HOME ${jdk} \
