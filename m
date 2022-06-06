From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] nixos/testing: Rename local variable
Date: Mon, 06 Jun 2022 14:17:21 +0000
Message-ID: <176557.patch.9ed4ff1d3b9e@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/9ed4ff1d3b9ed7ec901ad3a47850196d25a97a0f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 2429e8283cb7..361d2ba9fddc 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -243,13 +243,13 @@ in
           lib.concatMapStrings (x: "  ${x.name}     --after-->\n") (sorted.cycle)
           + "  ${(lib.head sorted.cycle).name}";
         sortedEnable = lib.filter (c: c.value.enable) sortedList;
-        nextChoice = (lib.head sortedEnable).name;
+        nextDecision = (lib.head sortedEnable).name;
       in
       if sortedEnable == [ ]
       then config
       else
         lib.recurseIntoAttrs (
-          lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.module.result) config.matrix.${nextChoice}.choice
+          lib.mapAttrs' (k: v: lib.nameValuePair "${nextDecision}-${k}" v.module.result) config.matrix.${nextDecision}.choice
         ) // config.exposeIntermediateAttrs config;
   };
 }
