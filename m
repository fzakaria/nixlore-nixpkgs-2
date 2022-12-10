From: "SubhrajyotiSen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove debug commands
Date: Sat, 10 Dec 2022 08:06:43 +0000
Message-ID: <205421.patch.4ff5fe8b109d@nixpkgs.nixlore.dev>
In-Reply-To: <205421@nixpkgs.nixlore.dev>
References: <205421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205421/commits/4ff5fe8b109dbd8aeb650d4cd6b609fe31dc4aac
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/detekt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
index 0665050407b2..1700cdbacc59 100644
--- a/pkgs/development/tools/detekt/default.nix
+++ b/pkgs/development/tools/detekt/default.nix
@@ -18,13 +18,11 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    pwd
     ./gradlew :detekt-cli:distZip
     mkdir $out
     unzip detekt-cli/build/distributions/detekt-cli-1.22.0.zip -d $out
     mv $out/detekt-cli-${version}/* $out
     rm -rf $out/detekt-cli-${version}
-    rm -rf *
   '';
 
   postFixup = ''
