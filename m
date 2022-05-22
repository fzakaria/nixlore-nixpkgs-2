From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.custom-ca: fix meta evaluation
Date: Sun, 22 May 2022 13:58:53 +0000
Message-ID: <173996.patch.bf1aabe3c1b1@nixpkgs.nixlore.dev>
In-Reply-To: <173996@nixpkgs.nixlore.dev>
References: <173996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173996/commits/bf1aabe3c1b1ca19e8c2f1ef60338b3b4683a77e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test case: nix eval -f. nixosTests.custom-ca.firefox.meta
---
 nixos/tests/custom-ca.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
index 8e91bd3eead2..73e47c3c9d0d 100644
--- a/nixos/tests/custom-ca.nix
+++ b/nixos/tests/custom-ca.nix
@@ -11,6 +11,8 @@
 with import ../lib/testing-python.nix { inherit system pkgs; };
 
 let
+  inherit (pkgs) lib;
+
   makeCert = { caName, domain }: pkgs.runCommand "example-cert"
   { buildInputs = [ pkgs.gnutls ]; }
   ''
