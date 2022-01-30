From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dhcpcd: don't assert for hardened malloc, use scudo instead
Date: Sun, 30 Jan 2022 18:28:17 +0000
Message-ID: <157430.patch.68a919171da8@nixpkgs.nixlore.dev>
In-Reply-To: <157430@nixpkgs.nixlore.dev>
References: <157430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157430/commits/68a919171da82bb9f837597681b6c29848bc5150
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/malloc-providers.nix    | 44 ++++++++++++++++++++
 nixos/modules/config/malloc.nix              | 43 +------------------
 nixos/modules/services/networking/dhcpcd.nix | 26 ++++++------
 3 files changed, 57 insertions(+), 56 deletions(-)
 create mode 100644 nixos/modules/config/malloc-providers.nix

diff --git a/nixos/modules/config/malloc-providers.nix b/nixos/modules/config/malloc-providers.nix
new file mode 100644
index 000000000000..39958f49b822
--- /dev/null
+++ b/nixos/modules/config/malloc-providers.nix
@@ -0,0 +1,44 @@
+{ pkgs }:
+
+{
+  graphene-hardened = {
+    libPath = "${pkgs.graphene-hardened-malloc}/lib/libhardened_malloc.so";
+    description = ''
+      An allocator designed to mitigate memory corruption attacks, such as
+      those caused by use-after-free bugs.
+    '';
+  };
+
+  jemalloc = {
+    libPath = "${pkgs.jemalloc}/lib/libjemalloc.so";
+    description = ''
+      A general purpose allocator that emphasizes fragmentation avoidance
+      and scalable concurrency support.
+    '';
+  };
+
+  scudo = let
+    platformMap = {
+      aarch64-linux = "aarch64";
+      x86_64-linux  = "x86_64";
+    };
+
+    systemPlatform = platformMap.${pkgs.stdenv.hostPlatform.system} or (throw "scudo not supported on ${pkgs.stdenv.hostPlatform.system}");
+  in {
+    libPath = "${pkgs.llvmPackages_latest.compiler-rt}/lib/linux/libclang_rt.scudo-${systemPlatform}.so";
+    description = ''
+      A user-mode allocator based on LLVM Sanitizer’s CombinedAllocator,
+      which aims at providing additional mitigations against heap based
+      vulnerabilities, while maintaining good performance.
+    '';
+  };
+
+  mimalloc = {
+    libPath = "${pkgs.mimalloc}/lib/libmimalloc.so";
+    description = ''
+      A compact and fast general purpose allocator, which may
+      optionally be built with mitigations against various heap
+      vulnerabilities.
+    '';
+  };
+}
diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index a3fed33afa18..122608c3e075 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -5,48 +5,7 @@ let
   cfg = config.environment.memoryAllocator;
 
   # The set of alternative malloc(3) providers.
-  providers = {
-    graphene-hardened = {
-      libPath = "${pkgs.graphene-hardened-malloc}/lib/libhardened_malloc.so";
-      description = ''
-        An allocator designed to mitigate memory corruption attacks, such as
-        those caused by use-after-free bugs.
-      '';
-    };
-
-    jemalloc = {
-      libPath = "${pkgs.jemalloc}/lib/libjemalloc.so";
-      description = ''
-        A general purpose allocator that emphasizes fragmentation avoidance
-        and scalable concurrency support.
-      '';
-    };
-
-    scudo = let
-      platformMap = {
-        aarch64-linux = "aarch64";
-        x86_64-linux  = "x86_64";
-      };
-
-      systemPlatform = platformMap.${pkgs.stdenv.hostPlatform.system} or (throw "scudo not supported on ${pkgs.stdenv.hostPlatform.system}");
-    in {
-      libPath = "${pkgs.llvmPackages_latest.compiler-rt}/lib/linux/libclang_rt.scudo-${systemPlatform}.so";
-      description = ''
-        A user-mode allocator based on LLVM Sanitizer’s CombinedAllocator,
-        which aims at providing additional mitigations against heap based
-        vulnerabilities, while maintaining good performance.
-      '';
-    };
-
-    mimalloc = {
-      libPath = "${pkgs.mimalloc}/lib/libmimalloc.so";
-      description = ''
-        A compact and fast general purpose allocator, which may
-        optionally be built with mitigations against various heap
-        vulnerabilities.
-      '';
-    };
-  };
+  providers = import ./malloc-providers.nix { inherit pkgs; };
 
   providerConf = providers.${cfg.provider};
 
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 3eb7ca99eafd..3328989f8d74 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -183,20 +183,6 @@ in
 
   config = mkIf enableDHCP {
 
-    assertions = [ {
-      # dhcpcd doesn't start properly with malloc ∉ [ libc scudo ]
-      # see https://github.com/NixOS/nixpkgs/issues/151696
-      assertion =
-        dhcpcd.enablePrivSep
-          -> elem config.environment.memoryAllocator.provider [ "libc" "scudo" ];
-      message = ''
-        dhcpcd with privilege separation is incompatible with chosen system malloc.
-          Currently only the `libc` and `scudo` allocators are known to work.
-          To disable dhcpcd's privilege separation, overlay Nixpkgs and override dhcpcd
-          to set `enablePrivSep = false`.
-      '';
-    } ];
-
     systemd.services.dhcpcd = let
       cfgN = config.networking;
       hasDefaultGatewaySet = (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "")
@@ -215,6 +201,18 @@ in
         # dhcpcd.  So do a "systemctl restart" instead.
         stopIfChanged = false;
 
+        # dhcpcd doesn't start properly with malloc ∉ [ libc scudo ]
+        # see https://github.com/NixOS/nixpkgs/issues/151696
+        environment.LD_PRELOAD =
+          let
+            malloc = config.environment.memoryAllocator.provider;
+          in
+            mkIf
+              (dhcpcd.enablePrivSep && ! elem malloc [ "libc" "scudo" ])
+              (builtins.trace
+                "dhcpcd cannot use the configured system memory allocator `${malloc}`, using `scudo` instead"
+                (import ../../config/malloc-providers.nix { inherit pkgs; }).scudo.libPath);
+
         path = [ dhcpcd pkgs.nettools pkgs.openresolv ];
 
         unitConfig.ConditionCapability = "CAP_NET_ADMIN";
