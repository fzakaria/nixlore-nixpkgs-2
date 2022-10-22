From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Import the flake default module by default
Date: Sat, 22 Oct 2022 12:20:44 +0000
Message-ID: <197215.patch.985a7a338bd9@nixpkgs.nixlore.dev>
In-Reply-To: <197215@nixpkgs.nixlore.dev>
References: <197215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197215/commits/985a7a338bd9268c8fa22234f5291dc6fb86643a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config-minimal.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/lib/eval-config-minimal.nix b/nixos/lib/eval-config-minimal.nix
index d45b9ffd4261..e37df561ac88 100644
--- a/nixos/lib/eval-config-minimal.nix
+++ b/nixos/lib/eval-config-minimal.nix
@@ -40,6 +40,12 @@ let
     inherit prefix modules;
     specialArgs = {
       modulesPath = builtins.toString ../modules;
+      prepareImport = x:
+        # TODO https://github.com/NixOS/nix/issues/7186
+        #      x._type or null == "flake"
+        if x?sourceInfo && x?inputs && x?nixosModules.default
+        then x.nixosModules.default
+        else x;
     } // specialArgs;
   };
 
