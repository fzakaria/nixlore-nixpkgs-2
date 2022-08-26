From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix randstructSeed support for 5.19
Date: Fri, 26 Aug 2022 13:45:45 +0000
Message-ID: <187732.rc956060073@nixpkgs.nixlore.dev>
In-Reply-To: <187732.rc955758663@nixpkgs.nixlore.dev>
References: <187732@nixpkgs.nixlore.dev> <187732.rc955758663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187732#discussion_r956060073
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -132,6 +132,11 @@ let
>              --replace NIXOS_RANDSTRUCT_SEED \
>              $(echo ${randstructSeed}${src} ${configfile} | sha256sum | cut -d ' ' -f 1 | tr -d '\n')
>          fi
> +        if [ -f scripts/gen-randstruct-seed.sh ]; then
> +          substituteInPlace scripts/gen-randstruct-seed.sh \
> +            --replace NIXOS_RANDSTRUCT_SEED \
> +            $(echo ${randstructSeed}${src} ${configfile} | sha256sum | cut -d ' ' -f 1 | tr -d '\n')
> +        fi

Good idea!  I applied your suggestion and confirmed I can still rebuild my kernel.
