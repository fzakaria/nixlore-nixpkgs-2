From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Fri, 24 Sep 2021 22:35:22 +0000
Message-ID: <139334.c926953934@nixpkgs.nixlore.dev>
In-Reply-To: <139334@nixpkgs.nixlore.dev>
References: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334#issuecomment-926953934
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how it'll be most comfortable for you on Ubuntu WSL to do this, but you will need an expression like in @bjornfor's comment. Note the difference - what you did was installing two packages but you did not make `gnuradio` aware of the other package[1], with `gnuradio.override { extraPackages = [];}` you create a derivation of gnuradio that has `GRC_BLOCKS_PATH` set properly.

[1]: It's an unintuitive behavior people new to the Nix world are surprised to confront.

`nix-env` is deprecated in favor of declarative ways to install packages for your system, such as [home-manager](https://nix-community.github.io/home-manager) which will allow you to write such an expression and install and update it with a command like `home-manager switch`.

I'd also consider using the new Nix command line interface of what we call `nixUnstable`. You can install it with:

https://github.com/numtide/nix-unstable-installer

And then install `gnuradio3_8` with the following command:
```
nix profile install --impure --expr 'with (import <nixpkgs>{}); gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
```
I think with `nix-env` you can also install that wrapped gnuradio3_8 derivation with (untested):
```
nix-env -f<nixpkgs> -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
```
