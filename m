From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pet: split ldflags into parts
Date: Fri, 14 Apr 2023 13:41:45 +0000
Message-ID: <226153.patch.2944ade41117@nixpkgs.nixlore.dev>
In-Reply-To: <226153@nixpkgs.nixlore.dev>
References: <226153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226153/commits/2944ade41117059cdfb76610882ae3fe115a71dc
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/development/tools/pet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pet/default.nix b/pkgs/development/tools/pet/default.nix
index 790a9dd4d99c..5b34d2506524 100644
--- a/pkgs/development/tools/pet/default.nix
+++ b/pkgs/development/tools/pet/default.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
   vendorSha256 = "sha256-dUvp7FEW09V0xMuhewPGw3TuAic/sD7xyXEYviZ2Ivs=";
 
   ldflags = [
-    "-s -w -X github.com/knqyf263/pet/cmd.version=${version}"
+    "-s" "-w" "-X=github.com/knqyf263/pet/cmd.version=${version}"
   ];
 
   doCheck = false;
