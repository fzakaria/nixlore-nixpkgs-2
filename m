From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnftnl: Enable parallel building. Disable -fortify when cross-compiling with Clang
Date: Thu, 20 Oct 2022 14:12:25 +0000
Message-ID: <195975.rc1000689220@nixpkgs.nixlore.dev>
In-Reply-To: <195975.rc996325606@nixpkgs.nixlore.dev>
References: <195975@nixpkgs.nixlore.dev> <195975.rc996325606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195975#discussion_r1000689220
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnftnl/default.nix b/pkgs/development/libraries/libnftnl/default.nix
> @@ -12,6 +12,19 @@ stdenv.mkDerivation rec {
> [...]
> +  #
> +  # # object.c:399:19: error: no member named '__builtin___snprintf_chk' in 'struct obj_ops'
> +  # #                 ret = obj->ops->snprintf(buf + offset, remain, flags, obj);
> +  preConfigure = lib.optionalString stdenv.cc.isClang ''
> +    for f in $(find include src -type f | grep -E '\.(c|h)$'); do
> +      substituteInPlace "$f" \
> +        --replace snprintf op_snprintf
> +    done

Absolutely @risicle; thank you for your suggestion.

I have also added an extra check to make sure we are cross-compiling.
