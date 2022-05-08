From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mongodb: use default gcc version
Date: Sun, 08 May 2022 01:12:04 +0000
Message-ID: <172009.patch.f627a6fa08f6@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009/commits/f627a6fa08f6e743df4e37ea43f52dfd9e6e856c
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6b9bad57e23..872976a5de65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22604,7 +22604,6 @@ with pkgs;
   mongodb-5_0 = callPackage ../servers/nosql/mongodb/v5_0.nix {
     sasl = cyrus_sasl;
     boost = boost17x.override { enableShared = false; };
-    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
     inherit (darwin) cctools;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
