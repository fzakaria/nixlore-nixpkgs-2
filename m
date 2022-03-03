From: "Kenji Maillard" <kenji@maillard.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] propagate equations as a build input
Date: Thu, 03 Mar 2022 14:49:21 +0000
Message-ID: <162639.patch.48e6658b94a8@nixpkgs.nixlore.dev>
In-Reply-To: <162639@nixpkgs.nixlore.dev>
References: <162639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162639/commits/48e6658b94a8dd923e70d0a49365bb1a31d90173
X-GitHub-Login: kyoDralliam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/metacoq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index 23abcf6b27da..583d8b7adb91 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -38,8 +38,8 @@ let
 
         extraNativeBuildInputs = [ which ];
         mlPlugin = true;
-        extraBuildInputs = [ equations coq.ocamlPackages.zarith ];
-        propagatedBuildInputs = metacoq-deps;
+        extraBuildInputs = [ coq.ocamlPackages.zarith ];
+        propagatedBuildInputs = [ equations ] ++ metacoq-deps;
 
         patchPhase =  ''
           patchShebangs ./configure.sh
