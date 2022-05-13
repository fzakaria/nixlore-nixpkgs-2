From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable certigo test on Darwin-x86_64
Date: Fri, 13 May 2022 02:11:32 +0000
Message-ID: <172790.patch.b2a471045bd5@nixpkgs.nixlore.dev>
In-Reply-To: <172790@nixpkgs.nixlore.dev>
References: <172790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172790/commits/b2a471045bd52e300278da819392519e12a7e2fa
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverts #167546.

Hydra Darwin x86_64 tests have been failing since merge
https://hydra.nixos.org/job/nixpkgs/trunk/certigo.x86_64-darwin

ZHF: #172160
---
 pkgs/tools/admin/certigo/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/certigo/default.nix b/pkgs/tools/admin/certigo/default.nix
index d31cb6a0ef66..541f23058ef2 100644
--- a/pkgs/tools/admin/certigo/default.nix
+++ b/pkgs/tools/admin/certigo/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, stdenv, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
   pname = "certigo";
@@ -13,6 +13,11 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-qS/tIi6umSuQcl43SI4LyL0k5eWfRWs7kVybRPGKcbs=";
 
+  # Go running under Hydra Darwin x86_64 picks CHAPOLY instead of AES-GCM as
+  # the default TLS ciphersuite, and breaks the arguably flakey `TestConnect`
+  # test.
+  doCheck = !(stdenv.isDarwin && stdenv.isx86_64);
+
   meta = with lib; {
     description = "A utility to examine and validate certificates in a variety of formats";
     homepage = "https://github.com/square/certigo";
