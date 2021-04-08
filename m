From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isl: make musl/bootstrap package bit-by-bit reproducible
Date: Thu, 08 Apr 2021 23:43:22 +0000
Message-ID: <106587.c816304041@nixpkgs.nixlore.dev>
In-Reply-To: <106587@nixpkgs.nixlore.dev>
References: <106587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106587#issuecomment-816304041
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the `configure` script guesses the architecture of the host. I see two possibilities to approach this:

1. Define an architecture mapping for `stdenv.hostPlatform.system` and pass it using `--with-gcc-arch=`. That's what the `imagemagick` derivation does:
https://github.com/NixOS/nixpkgs/blob/40be12c695e5e22dde20d171afbb20a1418972d8/pkgs/applications/graphics/ImageMagick/7.0.nix#L43

2. Set the `--with-gcc-arch=` option to `generic`. This will, in turn, try to set the GCC options `-march=` and `-mtune=` to `generic`. At least for the `-march` option, `generic` [is not a valid value](https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html) but this doesn't cause any harm as the `-march=` option gets omitted altogether then. `libffi` uses this approach: 
https://github.com/NixOS/nixpkgs/blob/1ce6b05ea18de429b2ddf06332b99264cdb49bb1/pkgs/development/libraries/libffi/default.nix#L24

I'd go for the second option as it doesn't require a mapping for all the architectures we support.
