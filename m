From: "Kenji Maillard" <kenji@maillard.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] do not overload nativeBuildInputs
Date: Thu, 03 Mar 2022 14:49:18 +0000
Message-ID: <162639.patch.7aaa7cbc3a46@nixpkgs.nixlore.dev>
In-Reply-To: <162639@nixpkgs.nixlore.dev>
References: <162639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162639/commits/7aaa7cbc3a464a8bc51d6aa5c5990372c70af4be
X-GitHub-Login: kyoDralliam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/metacoq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index 4081b04e3214..4fc3a595d674 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -36,7 +36,7 @@ let
       derivation = mkCoqDerivation ({
         inherit version pname defaultVersion release releaseRev repo owner;
 
-        nativeBuildInputs = [ which ];
+        extraNativeBuildInputs = [ which ];
         mlPlugin = true;
         extraBuildInputs = [ equations coq.ocamlPackages.zarith ];
         propagatedBuildInputs = metacoq-deps;
