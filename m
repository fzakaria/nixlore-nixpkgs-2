From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] (firstEvaluation (naiveWorkingTest flakePartsModule))
Date: Mon, 20 Mar 2023 09:01:47 +0000
Message-ID: <222155.patch.048003bba398@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/048003bba398951799dbdd2ffb8022a86c436a8b
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flakeModule.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/flakeModule.nix b/flakeModule.nix
index c057fe9587d6..07bf46fe4596 100644
--- a/flakeModule.nix
+++ b/flakeModule.nix
@@ -50,7 +50,7 @@ let
         type = types.lazyAttrsOf types.unspecified;
         description = "Attribute set of `pkgs` named by `system`";
         internal = true;
-        default = genAttrs lib.systems.parsedPlatform config.nixpkgs.mkPkgsFromSystem;
+        default = lib.genAttrs lib.systems.flakeExposed config.nixpkgs.mkPkgsFromSystem;
       };
     };
   };
