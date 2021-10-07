From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Review changes
Date: Thu, 07 Oct 2021 09:24:31 +0000
Message-ID: <140847.patch.ee50f5fd3a3e@nixpkgs.nixlore.dev>
In-Reply-To: <140847@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847/commits/ee50f5fd3a3e0749ef6def0d1bcea0c5144592ca
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/time-ghc-modules/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
index 1efa73e7ddf4..0a5aac6d51ab 100644
--- a/pkgs/development/tools/time-ghc-modules/default.nix
+++ b/pkgs/development/tools/time-ghc-modules/default.nix
@@ -21,9 +21,11 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  buildInputs = [makeWrapper];
+  nativeBuildInputs = [makeWrapper];
 
   buildPhase = ''
+    runHook preBuild
+
     mkdir -p $out/bin
     cp ./time-ghc-modules $out/bin/time-ghc-modules
     wrapProgram $out/bin/time-ghc-modules --prefix PATH : ${lib.makeBinPath [ sqlite python3 coreutils findutils gnused ]}
@@ -33,6 +35,8 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/bin/dist
     cp ./dist/index.html $out/bin/dist/index.html
+
+    runHook postBuild
   '';
 
   dontInstall = true;
