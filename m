From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] docopts: build only necessary binaries
Date: Mon, 14 Dec 2020 18:40:29 +0000
Message-ID: <106917.patch.b5d9be6aa2cc@nixpkgs.nixlore.dev>
In-Reply-To: <106917@nixpkgs.nixlore.dev>
References: <106917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106917/commits/b5d9be6aa2ccda11b4cc2cec052660b1514eba1d
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/docopts/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/docopts/default.nix b/pkgs/development/tools/misc/docopts/default.nix
index ed543c426077..98a24ca5ebe4 100644
--- a/pkgs/development/tools/misc/docopts/default.nix
+++ b/pkgs/development/tools/misc/docopts/default.nix
@@ -15,9 +15,10 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
+  subPackages = [ "./" ];
+
   postInstall = ''
     install -D -m 755 ./go/src/$goPackagePath/docopts.sh $out/bin/docopts.sh
-    rm $out/bin/json_t
   '';
 
   meta = with stdenv.lib; {
