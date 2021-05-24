From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Mon, 24 May 2021 06:28:32 +0000
Message-ID: <123989.rc637717957@nixpkgs.nixlore.dev>
In-Reply-To: <123989.patch.602b5f8747e6@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev> <123989.patch.602b5f8747e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#discussion_r637717957
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -20,15 +20,23 @@ if [ -z "${NIX_BINTOOLS_WRAPPER_FLAGS_SET_@suffixSalt@:-}" ]; then
> [...]
>  fi
>  
> -setDynamicLinker=1
>  
>  # Optionally filter out paths not refering to the store.
>  expandResponseParams "$@"
> +
> +# NIX_LINK_TYPE is set if ld has been called through our cc wrapper

Maybe something like this?
```suggestion
# NIX_LINK_TYPE is set if ld has been called through our cc wrapper. We take
# advantage of this to avoid both recalculating it, and also repeating other
# processing cc wrapper has already done.
```
