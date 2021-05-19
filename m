From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Wed, 19 May 2021 17:10:59 +0000
Message-ID: <123535.rc635434128@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc635408560@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc635408560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r635434128
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -318,23 +321,46 @@ rec {
> [...]
> +          mkdir -p $output_path
> +          for i in $(eval cat \$${output}PathsPath); do
> +            ${lndir}/bin/lndir -silent $i $output_path
> +
> +            # Replace previously propagated build outputs with our
> +            # main output
> +            if [ -e $output_path/nix-support/propagated-build-inputs ]; then
> +              rm $output_path/nix-support/propagated-build-inputs

`propagatedBuildInputs` attribute [generates](https://github.com/NixOS/nixpkgs/blob/066fb63b0285cae5dc724ef2fd0b1f6c177e02cf/pkgs/stdenv/generic/setup.sh#L1155) the file in designated `dev` output (in the [order of preference](https://github.com/NixOS/nixpkgs/blob/066fb63b0285cae5dc724ef2fd0b1f6c177e02cf/pkgs/build-support/setup-hooks/multiple-outputs.sh#L32) `$outputDev`, `dev`, `out`).
