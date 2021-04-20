From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index fix parameter Security default value
Date: Tue, 20 Apr 2021 15:40:09 +0000
Message-ID: <119961.patch.bd0ade2f823a@nixpkgs.nixlore.dev>
In-Reply-To: <119961@nixpkgs.nixlore.dev>
References: <119961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119961/commits/bd0ade2f823ad22c8f4a9886cf5dc4d3f50b9225
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-index/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix-index/default.nix b/pkgs/tools/package-management/nix-index/default.nix
index 07d0e9f3a9dd..c021ad4fa2c1 100644
--- a/pkgs/tools/package-management/nix-index/default.nix
+++ b/pkgs/tools/package-management/nix-index/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, rustPlatform, fetchFromGitHub, pkg-config, makeWrapper, openssl, curl
-, nix, Security
+, nix
+, Security ? null
 }:
 
 rustPlatform.buildRustPackage rec {
