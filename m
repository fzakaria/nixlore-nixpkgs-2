From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable AMD SME, SEV, SEV-SE, SEV-SNP on x86_64
Date: Fri, 02 Dec 2022 07:36:34 +0000
Message-ID: <203908.rc1037859873@nixpkgs.nixlore.dev>
In-Reply-To: <203908.rc1036997093@nixpkgs.nixlore.dev>
References: <203908@nixpkgs.nixlore.dev> <203908.rc1036997093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203908#discussion_r1037859873
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -521,6 +521,15 @@ let
>        X86_SGX     = whenAtLeast "5.11" yes;
>        # Allow KVM guests to load SGX enclaves
>        X86_SGX_KVM = whenAtLeast "5.13" yes;
> +
> +      # AMD Cryptographic Coprocessor (CCP)
> +      CRYPTO_DEV_CCP  = whenAtLeast "4.14" yes;
> +      # AMD SME
> +      AMD_MEM_ENCRYPT = whenAtLeast "4.14" yes;

Fixed: https://github.com/NixOS/nixpkgs/compare/c6ee306837ae7ab651cf38fc3b44177f2af853db..c0ae4817572173a4b4c45899d5d6e5a9c7c01d73
