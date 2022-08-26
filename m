From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix randstructSeed support for 5.19
Date: Fri, 26 Aug 2022 07:47:04 +0000
Message-ID: <187732.rc955758663@nixpkgs.nixlore.dev>
In-Reply-To: <187732.patch.2005fc2f9d11@nixpkgs.nixlore.dev>
References: <187732@nixpkgs.nixlore.dev> <187732.patch.2005fc2f9d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187732#discussion_r955758663
X-GitHub-Login: chkno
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

Instead of duplicating the substituteInPlace, iterate over the files that need this treatment.

(Note: Due to GitHub bug https://github.com/isaacs/github/issues/284 / https://github.com/community/community/discussions/4452 , I am unable to correctly set the range-to-be-replaced of this suggested change.  It should include two additional lines above the range GitHub displays.)

```suggestion
        for file in \
          scripts/gcc-plugins/gen-random-seed.sh \
          scripts/gen-randstruct-seed.sh \
        ;do
          if [ -f "$file" ]; then
            substituteInPlace "$file" \
              --replace NIXOS_RANDSTRUCT_SEED \
              $(echo ${randstructSeed}${src} ${configfile} | sha256sum | cut -d ' ' -f 1 | tr -d '\n')
          fi
        done
```
