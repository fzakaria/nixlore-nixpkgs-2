From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable AMD SME, SEV, SEV-SE, SEV-SNP on x86_64
Date: Thu, 01 Dec 2022 11:27:01 +0000
Message-ID: <203908.rc1036997093@nixpkgs.nixlore.dev>
In-Reply-To: <203908.patch.c0ae48175721@nixpkgs.nixlore.dev>
References: <203908@nixpkgs.nixlore.dev> <203908.patch.c0ae48175721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203908#discussion_r1036997093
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

After #201845 this maybe should be:

```suggestion
      # AMD Cryptographic Coprocessor (CCP)
      CRYPTO_DEV_CCP  = yes;
      # AMD SME
      AMD_MEM_ENCRYPT = yes;
```
