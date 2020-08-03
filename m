From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: separate fetch and check steps
Date: Mon, 03 Aug 2020 14:58:35 +0000
Message-ID: <94575.rc464469097@nixpkgs.nixlore.dev>
In-Reply-To: <94575.patch.c1fce8f81483@nixpkgs.nixlore.dev>
References: <94575@nixpkgs.nixlore.dev> <94575.patch.c1fce8f81483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94575#discussion_r464469097
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -13,12 +13,17 @@ jobs:
> [...]
> -        curl -sSf -O -L -C - https://github.com/editorconfig-checker/editorconfig-checker/releases/download/$VERSION/ec-$OS-$ARCH.tar.gz && \
> +        curl -sSf -O -L -C - $ECC_URL/$VERSION/ec-$OS-$ARCH.tar.gz && \
>          tar xzf ec-$OS-$ARCH.tar.gz && \
> -        ./bin/ec-$OS-$ARCH -disable-indentation ${{ env.GIT_DIFF }}
> +        mv ./bin/ec-$OS-$ARCH ./bin/editorconfig-checker
> +    - name: Checking EditorConfig
> +      run: |
> +        ./bin/editorconfig-checker -disable-indentation \

That line break does not feel necessary, even with the line below you are below 80 characters. And IMO it does not improve readability.
