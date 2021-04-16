From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: make kernel assertion lenient
Date: Fri, 16 Apr 2021 07:40:31 +0000
Message-ID: <119595.patch.14120fa1924c@nixpkgs.nixlore.dev>
In-Reply-To: <119595@nixpkgs.nixlore.dev>
References: <119595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119595/commits/14120fa1924c4cdb619bb6943a34b974b741506c
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes ^1 the `kernel.version` property is not present; when it
happens, we want for all kernel-based assertions to pass and, in the
worst case, error-out at runtime.

[1]: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817200996
---
 nixos/modules/virtualisation/nixos-containers.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index f15d58758412..a3d2f971fb49 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -272,7 +272,13 @@ let
   };
 
   system = config.nixpkgs.localSystem.system;
-  kernelVersion = config.boot.kernelPackages.kernel.version;
+
+  # Sometimes ^1 the `kernel.version` property is not present; when it happens,
+  # we want for all kernel-based assertions to pass and, in the worst case,
+  # error-out at runtime.
+  #
+  # [1]: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817200996
+  kernelVersion = config.boot.kernelPackages.kernel.version or null;
 
   bindMountOpts = { name, ... }: {
 
@@ -482,7 +488,8 @@ in
                           assertions = [
                             {
                               assertion =
-                                (builtins.compareVersions kernelVersion "5.8" <= 0)
+                                kernelVersion != null
+                                -> builtins.compareVersions kernelVersion "5.8" <= 0
                                 -> config.privateNetwork
                                 -> stringLength name <= 11;
                               message = ''
