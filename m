From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosOptionsDoc: buildInputs -> nativeBuildInputs
Date: Fri, 07 Oct 2022 16:05:17 +0000
Message-ID: <194941.patch.09226fffcf07@nixpkgs.nixlore.dev>
In-Reply-To: <194941@nixpkgs.nixlore.dev>
References: <194941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194941/commits/09226fffcf076f976a9915ec7b9db12f5b2594a3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to make strictDepsByDefault work
---
 nixos/lib/make-options-doc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 6a1bb868c20d..9a75956b0d69 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -122,7 +122,7 @@ in rec {
 
   optionsJSON = pkgs.runCommand "options.json"
     { meta.description = "List of NixOS options in JSON format";
-      buildInputs = [
+      nativeBuildInputs = [
         pkgs.brotli
         (let
           self = (pkgs.python3Minimal.override {
