From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cbqn: move cbqn-bytecode out of derivation environment
Date: Sat, 02 Oct 2021 11:58:15 +0000
Message-ID: <140268.patch.90275e88fa0d@nixpkgs.nixlore.dev>
In-Reply-To: <140268@nixpkgs.nixlore.dev>
References: <140268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140268/commits/90275e88fa0d9b6396e7cb1f9dca7a9e9df46b7a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way if bqn-path != null, the derivation won't depend on cbqn-bytecode.
---
 .../interpreters/bqn/cbqn/default.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index 0f2cbdf8339e..b558ca192374 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -11,8 +11,16 @@ let
     rev = "97cbdc67fe6a9652c42daefadd658cc41c1e5ae3";
     hash = "sha256-F2Bv3n3C7zAhqKCMB6hT2iIWTjEqFdLBMyX6/w7V1SY=";
   };
+
+  cbqn-bytecode = fetchFromGitHub {
+    owner = "dzaima";
+    repo = "CBQN";
+    rev = "fdf0b93409d68d5ffd86c5670db27c240e6039e0";
+    hash = "sha256-A0zvpg+G37WNgyfrJuc5rH6L7Wntdbrz8pYEPreqgKE=";
+  };
 in
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation {
   pname = "cbqn";
   version = "0.0.0+unstable=2021-09-29";
 
@@ -23,13 +31,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-C34DpXab08mBm2oCQuaeq4fJPtQ5rVa/HlpL/nB9XjQ=";
   };
 
-  cbqn-bytecode = fetchFromGitHub {
-    owner = "dzaima";
-    repo = "CBQN";
-    rev = "fdf0b93409d68d5ffd86c5670db27c240e6039e0";
-    hash = "sha256-A0zvpg+G37WNgyfrJuc5rH6L7Wntdbrz8pYEPreqgKE=";
-  };
-
   dontConfigure = true;
 
   patches = [
