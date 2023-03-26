From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.67.1 -> 1.68.1
Date: Sun, 26 Mar 2023 13:29:37 +0000
Message-ID: <220373.c1484097117@nixpkgs.nixlore.dev>
In-Reply-To: <220373@nixpkgs.nixlore.dev>
References: <220373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220373#issuecomment-1484097117
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Could we enable fresh stabilized [sparse-registry](https://github.com/rust-lang/cargo/pull/11224/) for `fetchCargoTarball`? This can dramatically improve the fetching speed if we need a treewide hash update anyway.
> >
> >
> > Do you see this in this PR?
>
> No? I mean:
>
> ```diff
> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> index 36ab9316974..6c4f8e3053a 100644
> --- a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> +++ b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -62,8 +62,13 @@ in stdenv.mkDerivation ({
>      export CARGO_HOME=$(mktemp -d cargo-home.XXX)
>      CARGO_CONFIG=$(mktemp cargo-config.XXXX)
>  
> -    if [[ -n "$NIX_CRATES_INDEX" ]]; then
>      cat >$CARGO_HOME/config.toml <<EOF
> +    [registries.crates-io]
> +    protocol = 'sparse'
> +    EOF
> +
> +    if [[ -n "$NIX_CRATES_INDEX" ]]; then
> +    cat >>$CARGO_HOME/config.toml <<EOF
>      [source.crates-io]
>      replace-with = 'mirror'
>      [source.mirror]
> ```
>
> For `nix build -f . cargo-asm.cargoDeps -vL --rebuild`, sparse registry reduces building (fetching) time from 119.5s to 14.3s for me, which is about 8x speed.

Apologies, I meant: do you think I should do this change in this PR? I apologize if it has been taken aggressively. (English language barrier yadayada).
