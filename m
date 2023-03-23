From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Thu, 23 Mar 2023 12:27:10 +0000
Message-ID: <207969.rc1146110752@nixpkgs.nixlore.dev>
In-Reply-To: <207969.rc1057689435@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev> <207969.rc1057689435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#discussion_r1146110752
X-GitHub-Login: RaitoBezarius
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

We probably want to enable *them* explicitly in our kernel configuration, right? cc @K900 who might have an idea
