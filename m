From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 01 Jun 2022 03:03:58 +0000
Message-ID: <175649.rc886280576@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc886239692@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc886239692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886280576
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
> @@ -5,10 +5,18 @@
> [...]
> +        if [ -z "${forceShare-}" ]; then
> +            forceShare=( man doc info )
> +        fi
> +    else
> +        forceShare=( ${forceShare:-man doc info} )
> +    fi
> +
>      forceShare=${forceShare:=man doc info}

amended to the fixup commit
