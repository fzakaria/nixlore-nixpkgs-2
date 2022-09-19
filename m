From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minipro: 0.5 -> 0.6
Date: Mon, 19 Sep 2022 01:41:32 +0000
Message-ID: <191741.rc973815545@nixpkgs.nixlore.dev>
In-Reply-To: <191741.rc973812411@nixpkgs.nixlore.dev>
References: <191741@nixpkgs.nixlore.dev> <191741.rc973812411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191741#discussion_r973815545
X-GitHub-Login: hzeller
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

The default `CFLAGS` has no optimization  `-O0`. It looks like it is for convenience of development running a debugger and such, but not really something one would do for a production binary.
