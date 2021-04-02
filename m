From: "kolam" <kolam@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.taskell: jailbreak and dontCheck
Date: Fri, 02 Apr 2021 15:07:55 +0000
Message-ID: <118331.patch.2a649d0d598c@nixpkgs.nixlore.dev>
In-Reply-To: <118331@nixpkgs.nixlore.dev>
References: <118331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118331/commits/2a649d0d598c4b109d7b804627fc9866670081ef
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index deaca9341800..bca7d5720fa9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -817,4 +817,5 @@ self: super: builtins.intersectAttrs super {
   # Tests access internet
   prune-juice = dontCheck super.prune-juice;
 
+  taskell = dontCheck (doJailbreak super.taskell);
 }
