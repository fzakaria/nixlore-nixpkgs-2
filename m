From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Mon, 17 Jul 2023 18:12:33 +0000
Message-ID: <243595.rc1265736640@nixpkgs.nixlore.dev>
In-Reply-To: <243595.patch.acb182363b50@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev> <243595.patch.acb182363b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#discussion_r1265736640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -81,8 +81,15 @@ for flag in "${!hardeningEnableMap[@]}"; do
>        hardeningCFlags+=('-fPIC')
>        ;;
>      strictoverflow)
> -       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling strictoverflow >&2; fi
> -      hardeningCFlags+=('-fno-strict-overflow')
> +      if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling strictoverflow >&2; fi
> +      if (( @isClang@ )); then    # if (( @isClang@ )); then

```suggestion
      if (( @isClang@ )); then
```
