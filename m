From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Wed, 19 May 2021 16:28:42 +0000
Message-ID: <123535.rc635403449@nixpkgs.nixlore.dev>
In-Reply-To: <123535.patch.49f87c80f03f@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.patch.49f87c80f03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r635403449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -318,23 +321,46 @@ rec {
> [...]
>        ''
>          mkdir -p $out
>          for i in $(cat $pathsPath); do
>            ${lndir}/bin/lndir -silent $i $out
>          done
> +
> +        for output in ${toString secondaryOutputs}; do
> +          eval output_path=\$$output

Rather then eval, you can use indirect variable access: `output_path=${!output}`: https://tldp.org/LDP/abs/html/bashver2.html#EX78
