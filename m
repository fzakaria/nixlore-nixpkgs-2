From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkg-config: always pass --static in static builds
Date: Tue, 30 Nov 2021 11:12:17 +0000
Message-ID: <147958.rc759174488@nixpkgs.nixlore.dev>
In-Reply-To: <147958.patch.b0b727901cfb@nixpkgs.nixlore.dev>
References: <147958@nixpkgs.nixlore.dev> <147958.patch.b0b727901cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147958#discussion_r759174488
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh b/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
> @@ -12,10 +12,12 @@ if [ -z "${NIX_PKG_CONFIG_WRAPPER_FLAGS_SET_@suffixSalt@:-}" ]; then
> [...]
> +set -- "$@" @addFlags@
> +
>  if (( ${#role_suffixes[@]} > 0 )); then
>      # replace env var with nix-modified one
>      PKG_CONFIG_PATH=$PKG_CONFIG_PATH_@suffixSalt@ exec @prog@ "$@"
>  else
> -    # pkg-config isn't a bonafied dependency so ignore setup hook entirely
> +    # pkg-config isn't a bona fide dependency so ignore setup hook entirely

easier to understand for non-natives without having to look in the dictionary:

```suggestion
    # pkg-config isn't a real dependency so ignore setup hook entirely
```
