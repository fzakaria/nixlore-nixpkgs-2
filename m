From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Tue, 27 Dec 2022 13:48:13 +0000
Message-ID: <207969.rc1057689435@nixpkgs.nixlore.dev>
In-Reply-To: <207969.patch.3f52185de86e@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev> <207969.patch.3f52185de86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#discussion_r1057689435
X-GitHub-Login: ajs124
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

Does this actually evaluate to true on our default kernel config?

Also, for the record, I solved this issue downstream by applying the following overlay:
```nix
(self: super: {
  makeModulesClosure = { kernel, firmware, rootModules, allowMissing ? true }:
    super.callPackage "${super.path}/pkgs/build-support/kernel/modules-closure.nix" {
      inherit kernel firmware rootModules;
      allowMissing = true;
    };
})
```
Not having that sanity check sucks, but at least it makes my systems build and they work just fine.
