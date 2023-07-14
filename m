From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] bitcoind-abc: don't override boost
Date: Fri, 14 Jul 2023 14:26:17 +0000
Message-ID: <243488.patch.430210502a1a@nixpkgs.nixlore.dev>
In-Reply-To: <243488@nixpkgs.nixlore.dev>
References: <243488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243488/commits/430210502a1a963f197a15a867bea65b03bab8bb
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 590072343283..b16b35f58bd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36408,11 +36408,9 @@ with pkgs;
   besu = callPackage ../applications/blockchains/besu { };
 
   bitcoin-abc  = libsForQt5.callPackage ../applications/blockchains/bitcoin-abc {
-    boost = boost179;
     withGui = true;
   };
   bitcoind-abc = callPackage ../applications/blockchains/bitcoin-abc {
-    boost = boost179;
     mkDerivation = stdenv.mkDerivation;
     withGui = false;
   };
