From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] nixos/testing/matrix.nix: Only set a default for the module argument
Date: Mon, 06 Jun 2022 14:17:12 +0000
Message-ID: <176557.patch.ac3c99570d8b@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/ac3c99570d8bc88f3c9350bddfd2a5fe5d14e601
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index a315e74a6c35..0dcd373a4d83 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -77,7 +77,7 @@ let
   inMatrixModule = decisionName: choiceName:
     {
       config = {
-        _module.args.${decisionName} = choiceName;
+        _module.args.${decisionName} = lib.mkDefault choiceName;
         matrixDecisionsMade.${decisionName} = choiceName;
         matrixIsRoot = false;
       };
