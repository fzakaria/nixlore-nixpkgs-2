From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 30 Apr 2022 07:24:46 +0000
Message-ID: <168826.rc862321637@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r862321637
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-visionfive.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-visionfive.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ./sd-image.nix
> +  ];
> +
> +  hardware.deviceTree.name = "starfive/jh7100-starfive-visionfive-v1.dtb";
> +  systemd.services."serial-getty@hvc0".enable = false;
> +  # Must disable when cross-compiling, as the host may not be able to execute a riscv64 program.
> +  # Related: #168829
> +  services.logrotate.checkConfig = false;

Already fixed in https://github.com/NixOS/nixpkgs/pull/166992
