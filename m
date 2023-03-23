From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Thu, 23 Mar 2023 11:47:01 +0000
Message-ID: <207969.rc1146062655@nixpkgs.nixlore.dev>
In-Reply-To: <207969.rc1057689435@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev> <207969.rc1057689435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#discussion_r1146062655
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

```
nix-repl> pkgs.linuxPackages_6_2.kernel.config.isEnabled "TCG_CRB"
false

nix-repl> (pkgs.linuxPackages_6_2.kernel.config.isEnabled "TCG_TIS") 
false
```

(same for 6.1, 5.15)
