From: "cfhammill" <cfhammill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpackages.RcppParallel: Patch shebang
Date: Mon, 13 Jul 2020 18:23:21 +0000
Message-ID: <93079.patch.3c503aa733ce@nixpkgs.nixlore.dev>
In-Reply-To: <93079@nixpkgs.nixlore.dev>
References: <93079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93079/commits/3c503aa733ce79b0fc236c84193a525b759a2e6b
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes hydra build error
---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index da42a5dd8200..7291d25cf34f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -705,6 +705,10 @@ let
       preConfigure = "patchShebangs configure";
     });
 
+    RcppParallel = old.RcppParallel.overrideDerivation (attrs: {
+      preConfigure = "patchShebangs configure";
+    });
+
     ggbio = old.ggbio.overrideDerivation (attrs: {
       patches = [
         (pkgs.fetchpatch {
