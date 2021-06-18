From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Fri, 18 Jun 2021 18:14:16 +0000
Message-ID: <124416.rc654606800@nixpkgs.nixlore.dev>
In-Reply-To: <124416.rc639285496@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev> <124416.rc639285496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#discussion_r654606800
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -323,6 +329,17 @@ in with passthru; stdenv.mkDerivation {
>      export DETERMINISTIC_BUILD=1;
>    '' + optionalString stdenv.hostPlatform.isMusl ''
>      export NIX_CFLAGS_COMPILE+=" -DTHREAD_STACK_SIZE=0x100000"
> +  '' +
> +
> +  # enableNoSemanticInterposition essentially sets that CFLAG -fno-semantic-interposition
> +  # which changes how symbols are looked up. This essentiall means we can't override

> Fix up the comment and I think this could be good to go.

No, I did not.
