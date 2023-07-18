From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Tue, 18 Jul 2023 06:27:11 +0000
Message-ID: <243595.rc1266289922@nixpkgs.nixlore.dev>
In-Reply-To: <243595.patch.acb182363b50@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev> <243595.patch.acb182363b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#discussion_r1266289922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -81,8 +81,15 @@ for flag in "${!hardeningEnableMap[@]}"; do
> [...]
> -       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling strictoverflow >&2; fi
> -      hardeningCFlags+=('-fno-strict-overflow')
> +      if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling strictoverflow >&2; fi
> +      if (( @isClang@ )); then
> +        # In Clang, -fno-strict-overflow only serves to set -fwrapv and is
> +        # reported as an unused CLI argument if -fwrapv or -fno-wrapv is set
> +        # explicitly, so we side step that by doing the conversion here.
> +        hardeningCFlags+=('-fwrapv')

```suggestion
        # In Clang, -fno-strict-overflow only serves to set -fwrapv and is
        # reported as an unused CLI argument if -fwrapv or -fno-wrapv is set
        # explicitly, so we side step that by doing the conversion here.
        # https://github.com/llvm/llvm-project/blob/dae52dd07d633673fe3ff2a6b5e5c71f9affc470/clang/lib/Driver/ToolChains/Clang.cpp#L6450-L6451
        hardeningCFlags+=('-fwrapv')
```
