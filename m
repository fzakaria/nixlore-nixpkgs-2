From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Wed, 02 Sep 2020 12:21:56 +0000
Message-ID: <95194.rc482025190@nixpkgs.nixlore.dev>
In-Reply-To: <95194.rc479812154@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev> <95194.rc479812154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#discussion_r482025190
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -34,6 +34,22 @@ while [ "$#" -gt 0 ]; do
>          --system|--closure)
>              system="$1"; shift 1
>              ;;
> +        --flake)

I have the an alias named `nixos-release-build` in my shell cfg that is `nix build -L -f nixos/release.nix --arg supportedSystems '[ builtins.currentSystem ]' --builders ''`.

With that you can test it in your `nixpkgs` checkout with `nixos-release-build manual` (and also e.g. tests with `nixos-release-build tests.foobar`).
