From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 17 Nov 2022 19:14:34 +0000
Message-ID: <175649.rc1025598057@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1025598057
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -175,6 +200,63 @@ addToSearchPath() {
> [...]
> +        nameref=( "$@" ${nameref+"${nameref[@]}"} )
> +    else
> +        nameref="$* ${nameref-}"
> +    fi
> +}
> +
> +# Same as above
> +_append() {

These 3 functions could be moved in to a separate pr
