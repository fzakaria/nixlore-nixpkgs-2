From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Sun, 02 Apr 2023 18:43:44 +0000
Message-ID: <207969.rc1155357586@nixpkgs.nixlore.dev>
In-Reply-To: <207969.rc1057689435@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev> <207969.rc1057689435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#discussion_r1155357586
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -333,9 +333,12 @@ in {
> [...]
> -      "autofs4"           # systemd needs this for some features
> -      "tpm-tis" "tpm-crb" # systemd-cryptenroll
> -    ];
> +      "autofs4" # systemd needs this for some features
> +    ]
> +      # systemd-cryptenroll
> +      ++ lib.optional (config.boot.kernelPackages.kernel.config.isEnabled "TCG_TIS") "tpm-tis"
> +      ++ lib.optional (config.boot.kernelPackages.kernel.config.isEnabled "TCG_CRB") "tpm-crb"

> Does this actually evaluate to true on our default kernel config?

No, despite `TCG_TIS` `TCG_CRB` are `m` for my default setting. The condition here doesn't work as expected.

The default kernel config cannot be accessed during evaluation, and we don't have a mechanism to check like that. `pkgs.linuxPackages.kernel.config` contains only `CONFIG_FW_LOADER`, `CONFIG_MODULES` and nothing else for me.

As a reference, `system.requiredKernelConfig` simply skip all checks for the default kernel.
https://github.com/NixOS/nixpkgs/blob/a575c243c23e2851b78c00e9fa245232926ec32f/nixos/modules/system/boot/kernel.nix#L345-L349

I propose to add a new option to guard the initrd TPM2 feature, which then sets `system.requiredKernelConfig` and `boot.initrd.availableKernelModules`. So it enables by default, and verifies for customized kernel.
