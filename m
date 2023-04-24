From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system.boot.kernel: warn about requiredKernelConfig limitations
Date: Mon, 24 Apr 2023 19:21:08 +0000
Message-ID: <228000.patch.d3538af9159f@nixpkgs.nixlore.dev>
In-Reply-To: <228000@nixpkgs.nixlore.dev>
References: <228000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228000/commits/d3538af9159f11bec0592bdeba3940ec60b10237
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I struggled a lot before realizing that
system.boot.kernel.requiredKernelConfig was not only being ignored
(due to kernel?features) but wasn't even really checking my
requirements against the true kernel configuration.

This commit updates the option documentation to warn others of the
limitations I discovered.

Long-term we should probably either remove this option or else have
it check the requirements against the true, final `.config` that was
used to build the kernel.
---
 nixos/modules/system/boot/kernel.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 0298e28f3289..17363157a998 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -243,6 +243,15 @@ in
         This option allows modules to specify the kernel config options that
         must be set (or unset) for the module to work. Please use the
         lib.kernelConfig functions to build list elements.
+
+        Important caveats:
+        - This option is completely ignored if the `config.boot.kernelPackages.kernel.features` attribute exists (even if it is the
+          empty list).
+        - These constraints are not checked against the true final kernel configuration:
+          - The constraints are checked *before* boot.kernelPackages.extraStructuredConfig is applied
+          - The constraints are checked *before* any unstructured configuration is applied
+          - Certain combinations of kernel configuration options "imply" others, causing them to be turned on (or off) automatically
+            by `make config` at build time.  The constraints are checked before this happens.
       '';
     };
 
