From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] Revert "openblas: enable multiple outputs"
Date: Mon, 08 Feb 2021 08:34:31 +0000
Message-ID: <112373.patch.f1c480e707db@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373/commits/f1c480e707dbe881ce606a6392061a93ef249ac4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7902256cfd1aeec4867e9f3f2fe30b05f6c151b1.
---
 pkgs/development/libraries/science/math/openblas/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 5573b0eaae75..28299971b81a 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -107,9 +107,6 @@ in
 stdenv.mkDerivation rec {
   pname = "openblas";
   version = "0.3.13";
-
-  outputs = [ "out" "dev" ];
-
   src = fetchFromGitHub {
     owner = "xianyi";
     repo = "OpenBLAS";
