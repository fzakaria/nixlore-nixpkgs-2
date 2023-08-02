From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] nimPackages.vmath: use legacy memory-management
Date: Wed, 02 Aug 2023 14:41:54 +0000
Message-ID: <246800.patch.28bf0ddbea84@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/28bf0ddbea847a8953fcf611e9a53dfe5e00051b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/vmath/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/nim-packages/vmath/default.nix b/pkgs/development/nim-packages/vmath/default.nix
index 4a19a9c49bb3..b7c0c37cbdfb 100644
--- a/pkgs/development/nim-packages/vmath/default.nix
+++ b/pkgs/development/nim-packages/vmath/default.nix
@@ -11,6 +11,8 @@ buildNimPackage rec {
     hash = "sha256-/v0lQIOMogTxFRtbssziW4W6VhMDepM6Si8igLgcx30=";
   };
 
+  nimFlags = [ "--mm:refc" ];
+
   doCheck = !stdenv.isDarwin;
 
   meta = with lib;
