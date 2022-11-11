From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Fri, 11 Nov 2022 16:50:43 +0000
Message-ID: <189676.rc1020393709@nixpkgs.nixlore.dev>
In-Reply-To: <189676.rc1018250678@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev> <189676.rc1018250678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#discussion_r1020393709
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -332,7 +332,10 @@ in {
>    config = mkIf (config.boot.initrd.enable && cfg.enable) {
>      system.build = { inherit initialRamdisk; };
>  
> -    boot.initrd.availableKernelModules = [ "autofs4" ]; # systemd needs this for some features
> +    boot.initrd.availableKernelModules = [
> +      "autofs4"           # systemd needs this for some features
> +      "tpm-tis" "tpm-crb" # systemd-cryptenroll

I think something like this might work:
```diff
--- a/nixos/modules/system/boot/systemd/initrd.nix                                                                                                                                    
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -334,8 +334,11 @@ in {
               
     boot.initrd.availableKernelModules = [
       "autofs4"           # systemd needs this for some features
-      "tpm-tis" "tpm-crb" # systemd-cryptenroll              
-    ];                                                                                    
+    ]                                                                                     
+      # systemd-cryptenroll                                                                                                                                                          
+      ++ lib.optional (config.boot.kernelPackages.kernel.config.isEnabled "TCG_TIS") "tpm-tis"
+      ++ lib.optional (config.boot.kernelPackages.kernel.config.isEnabled "TCG_CRB") "tpm-crb"                                                                     
+    ;                                                                                     
                                
     boot.initrd.systemd = {                                                               
       initrdBin = [pkgs.bash pkgs.coreutils cfg.package.kmod cfg.package] ++ config.system.fsPackages;                                                                              
```
but only if we actually set these options and don't rely on kernel defaults. Maybe.

For some reason `nixosTests.systemd-initrd-luks-fido2` and `nixosTests.systemd-initrd-luks-tpm2` build even with:
```
     boot.initrd.availableKernelModules = [
       "autofs4"           # systemd needs this for some features
     ];
```
so I'm not sure how to test.
