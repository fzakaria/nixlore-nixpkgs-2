From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/33] implement formatting suggestion from @RaitoBezarius
Date: Wed, 31 May 2023 16:54:06 +0000
Message-ID: <235230.patch.b8da7cd02e5c@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/b8da7cd02e5cc094b5211ede1f24dae02892441d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 37 +++++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6556eef9897c..4f160510a307 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -417,14 +417,35 @@ rec {
 
   mkSystem = components:
     assert types.parsedPlatform.check components;
-    assert ((components.kernel == kernels.ghcjs) != (components.cpu == cpuTypes.javascript))
-           -> throw "cpu==\"javascript\" and kernel==\"ghcjs\" are valid only with each other; you attempted to use cpu==\"${components.cpu.name}\" with kernel==\"${components.kernel.name}\"";
-    assert !(lib.elem components.kernel.name (components.abi.kernels or [ components.kernel.name ])) && !(isVc4 components)
-            -> throw "kernel ${components.kernel.name} does not allow abi ${components.abi.name}";
-    assert !(isVc4 components -> (with components; vendor.name == "" && kernel.name == "" && abi.name == "elf"))
-            -> throw (with components; "Broadcom VC4 CPUs may be used only in the grandfathered nonstandard triple `vc4-elf`; you tried to create ${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}");
-    assert !(isJavaScript components -> (with components; (vendor.name == "unknown" || vendor.name == "") && kernel == kernels.ghcjs && abi == abis.unknown))
-            -> throw (with components; "The special `javascript` \"cpu\" may be used only in the grandfathered nonstandard triple `javascript-unknown-ghcjs`; you tried to create ${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}");
+    assert with components;
+      (kernel == kernels.ghcjs) != (cpu == cpuTypes.javascript)
+      -> throw ''
+        cpu "javascript" and kernel "ghcjs" are valid only with each other;
+        you attempted to use cpu "${components.cpu.name}" with kernel
+        "${components.kernel.name}"
+      '';
+    assert with components;
+      !(lib.elem kernel.name (abi.kernels or [ kernel.name ])) &&
+      !(isVc4 components)
+       -> throw ''
+         kernel ${components.kernel.name} does not allow abi ${components.abi.name}
+       '';
+    assert with components;
+      !(isVc4 components -> (with components; vendor.name == "" && kernel.name == "" && abi.name == "elf"))
+       -> throw ''
+         Broadcom VC4 CPUs may be used only in the nonstandard triple "vc4-elf".
+         You tried to create "${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}".
+       '';
+    assert with components;
+      !(isJavaScript components ->
+        (vendor.name == "unknown" || vendor.name == "") &&
+        kernel == kernels.ghcjs &&
+        abi == abis.unknown)
+      -> throw ''
+      The special "javascript" cpu may be used only in the nonstandard triple
+      "javascript-unknown-ghcjs".  You tried to create
+      "${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}"
+      '';
 
     setType "system" components;
 
