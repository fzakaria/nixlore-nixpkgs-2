From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minipro: 0.5 -> 0.6
Date: Mon, 19 Sep 2022 02:24:03 +0000
Message-ID: <191741.rc973824046@nixpkgs.nixlore.dev>
In-Reply-To: <191741.rc973812411@nixpkgs.nixlore.dev>
References: <191741@nixpkgs.nixlore.dev> <191741.rc973812411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191741#discussion_r973824046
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

These warnings are more important for the developers (in fact, I sent some of these in a pull request upstream to minipro) to make sure that the code is clean. But for building the release binary they are not providing any benefit.
