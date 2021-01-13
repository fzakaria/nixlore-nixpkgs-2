From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Wed, 13 Jan 2021 17:41:00 +0000
Message-ID: <109296.rc556710206@nixpkgs.nixlore.dev>
In-Reply-To: <109296.rc556685657@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev> <109296.rc556685657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#discussion_r556710206
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -12,14 +12,14 @@ with stdenv.lib;
> [...]
>  
>    repo = "https://github.com/USBGuard/usbguard";
>  
>    src = fetchurl {
>      url = "${repo}/releases/download/${pname}-${version}/${pname}-${version}.tar.gz";
> -    sha256 = "1il5immqfxh2cj8wn1bfk7l42inflzgjf07yqprpz7r3lalbxc25";
> +    sha256 = "sha256-VheYbNXdGi0xEEFkihl32DbPTjOkEh1/glmfIUlqvEI=";
>    };

That's what I considered but it needs the `tar.gz` release rather than the `tar.gz` source

If it used the source code it'd need to run `./autogen.sh` which gets submodules and `autoreconf`
https://github.com/USBGuard/usbguard#compilation-installation

I guess `fetchFromGithub`/the just git one can grab submodules and `autoreconf` isn't too hard to run so I'll have a go soon
