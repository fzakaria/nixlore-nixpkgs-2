From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add oci-seccomp-bpf-hook
Date: Wed, 02 Sep 2020 10:46:39 +0000
Message-ID: <96761.c685603121@nixpkgs.nixlore.dev>
In-Reply-To: <96761@nixpkgs.nixlore.dev>
References: <96761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96761#issuecomment-685603121
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another nit, sorry. Could you flip the enable around please? 

```diff
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index b82f64ea05f..de97ba3f7bb 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -43,7 +43,7 @@ in
         '';
       };
 
-    enableOciSeccompBpfHook = mkOption {
+    ociSeccompBpfHook.enable = mkOption {
       type = types.bool;
       default = false;
       description = "Enable the OCI seccomp BPF hook";
@@ -122,7 +122,7 @@ in
       [network]
       cni_plugin_dirs = ["${pkgs.cni-plugins}/bin/"]
 
-      ${lib.optionalString (cfg.enableOciSeccompBpfHook == true) ''
+      ${lib.optionalString (cfg.ociSeccompBpfHook.enable == true) ''
       [engine]
       hooks_dir = [
         "${config.boot.kernelPackages.oci-seccomp-bpf-hook}",

```
