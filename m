From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/57] nixos/testing/matrix.nix: Only set a default for the module argument
Date: Mon, 04 Jul 2022 02:13:18 +0000
Message-ID: <180071.patch.4d12afad90a3@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/4d12afad90a32436bdc5956d9a17b98e7fb60996
X-GitHub-Login: andrew-hoff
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
