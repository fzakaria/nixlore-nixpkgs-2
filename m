From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: Search by file name rather than prefix
Date: Mon, 06 Jun 2022 12:24:52 +0000
Message-ID: <176542.rc890096212@nixpkgs.nixlore.dev>
In-Reply-To: <176542.patch.916da5633910@nixpkgs.nixlore.dev>
References: <176542@nixpkgs.nixlore.dev> <176542.patch.916da5633910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176542#discussion_r890096212
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
> @@ -22,8 +22,10 @@ bintoolsWrapper_addLDVars () {
>          # Python and Haskell packages often only have directories like $out/lib/ghc-8.4.3/ or
>          # $out/lib/python3.6/, so having them in LDFLAGS just makes the linker search unnecessary
>          # directories and bloats the size of the environment variable space.
> -        local -a glob=( $1/lib/lib* )
> -        if [ "${#glob[*]}" -gt 0 ]; then
> +        local -a glob1=( $1/lib/*.so )

Should we also detect `/lib/*.so.*` ?
