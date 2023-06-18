From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 18 Jun 2023 21:35:35 +0000
Message-ID: <229035.rc1233385258@nixpkgs.nixlore.dev>
In-Reply-To: <229035.patch.08f4fe20874e@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev> <229035.patch.08f4fe20874e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1233385258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -796,6 +796,42 @@ in
> [...]
> +        type = types.str;
> +        default = ({
> +          "i686-linux" = "tpm-tis";
> +          "x86_64-linux" = "tpm-tis";
> +          "ppc64-linux" = "tpm-spapr";
> +          "armv7-linux" = "tpm-tis-device";
> +          "aarch64-linux" = "tpm-tis-device";
> +        }.${pkgs.hostPlatform.system});

This should get an or to catch incompatible arches early
