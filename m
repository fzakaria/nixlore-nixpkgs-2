From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] bootspec: don't generate for containers
Date: Wed, 23 Nov 2022 10:58:19 +0000
Message-ID: <202498.patch.e1e8c44614df@nixpkgs.nixlore.dev>
In-Reply-To: <202498@nixpkgs.nixlore.dev>
References: <202498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202498/commits/e1e8c44614df3a7c66c1206ab52f7753f1bffea5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 0f03fbf71374..9100ea4e32e3 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -103,7 +103,9 @@ let
 
       echo -n "${toString config.system.extraDependencies}" > $out/extra-dependencies
 
-      ${bootSpec.writer}
+      ${optionalString (!config.boot.isContainer) ''
+        ${bootSpec.writer}
+      ''}
 
       ${config.system.extraSystemBuilderCmds}
     '';
