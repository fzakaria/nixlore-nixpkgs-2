From: "bmwalters" <bmwalters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minipro: 0.5 -> 0.6
Date: Mon, 19 Sep 2022 01:51:59 +0000
Message-ID: <191741.rc973817578@nixpkgs.nixlore.dev>
In-Reply-To: <191741.rc973812411@nixpkgs.nixlore.dev>
References: <191741@nixpkgs.nixlore.dev> <191741.rc973812411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191741#discussion_r973817578
X-GitHub-Login: bmwalters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/minipro/default.nix b/pkgs/tools/misc/minipro/default.nix
> @@ -7,23 +7,25 @@
> [...]
>    makeFlags = [
> +    "VERSION=${version}"
>      "PREFIX=$(out)"
>      "UDEV_DIR=$(out)/lib/udev"
>      "COMPLETIONS_DIR=$(out)/share/bash-completion/completions"
>      "PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
>      "CC=${stdenv.cc.targetPrefix}cc"
> +    "CFLAGS=-O2"

makes sense; my only concern is that upstream enables `-Wall -Wextra -W -Wno-sign-compare -Wno-unused-parameter` so by overriding cflags we're building with a different set of error flags
