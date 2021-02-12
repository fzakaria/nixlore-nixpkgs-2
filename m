From: "storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clpm: add runHook preBuild, postBuild, preInstall, postInstall
Date: Fri, 12 Feb 2021 13:38:16 +0000
Message-ID: <112901.patch.cf05ca3b7245@nixpkgs.nixlore.dev>
In-Reply-To: <112901@nixpkgs.nixlore.dev>
References: <112901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112901/commits/cf05ca3b7245334287c4918090302978e918f284
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clpm/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
index 453479b73366..0dfa99367ac6 100644
--- a/pkgs/development/tools/clpm/default.nix
+++ b/pkgs/development/tools/clpm/default.nix
@@ -23,13 +23,21 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
+    runHook preBuild
+
     ln -s ${openssl.out}/lib/libcrypto.so.* .
     ln -s ${openssl.out}/lib/libssl.so.* .
     common-lisp.sh --script scripts/build.lisp
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     INSTALL_ROOT=$out sh install.sh
+
+    runHook postInstall
   '';
 
   # fixupPhase results in fatal error in SBCL, `Can't find sbcl.core`
