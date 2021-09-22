From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] nixos/tests/atop: remove top-level string
Date: Wed, 22 Sep 2021 07:57:35 +0000
Message-ID: <138918.patch.cbd515e44cd3@nixpkgs.nixlore.dev>
In-Reply-To: <138918@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918/commits/cbd515e44cd3990d2bed07ebc487b38701755ae7
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attributes in the top-level of a test should be derivations,
otherwise they will cause an evaluation failure in hydra.
---
 nixos/tests/atop.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/atop.nix b/nixos/tests/atop.nix
index 1f8b005041f0..f7a90346f3d7 100644
--- a/nixos/tests/atop.nix
+++ b/nixos/tests/atop.nix
@@ -105,8 +105,6 @@ let assertions = rec {
 };
 in
 {
-  name = "atop";
-
   justThePackage = makeTest {
     name = "atop-justThePackage";
     machine = {
