From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Tue, 25 May 2021 23:38:20 +0000
Message-ID: <124416.rc639285496@nixpkgs.nixlore.dev>
In-Reply-To: <124416.patch.3089dc3b0611@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev> <124416.patch.3089dc3b0611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#discussion_r639285496
X-GitHub-Login: dotlambda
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

```suggestion
  # which changes how symbols are looked up. This essentially means we can't override
```
