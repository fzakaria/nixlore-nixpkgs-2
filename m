From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: 2.0 -> 2.1
Date: Sat, 28 Jan 2023 13:57:02 +0000
Message-ID: <213026.rc1089738822@nixpkgs.nixlore.dev>
In-Reply-To: <213026.rc1089678657@nixpkgs.nixlore.dev>
References: <213026@nixpkgs.nixlore.dev> <213026.rc1089678657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213026#discussion_r1089738822
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/setup_dxvk.sh b/pkgs/misc/dxvk/setup_dxvk.sh
> @@ -0,0 +1,265 @@
> [...]
> +
> +## Get information on the Wine environment
> +
> +export WINEPREFIX
> +
> +# check wine prefix before invoking wine, so that we
> +# don't accidentally create one if the user screws up
> +if ! $do_makeprefix && [ -n "$WINEPREFIX" ] && ! [ -f "$WINEPREFIX/system.reg" ]; then

Thanks. It’s failing because of the undefined variable. I’ve fixed that. I’m also going to add some tests for these things.
