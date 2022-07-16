From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jack-autoconnect: init at unstable-2021-02-01
Date: Sat, 16 Jul 2022 20:35:17 +0000
Message-ID: <181678.rc922718825@nixpkgs.nixlore.dev>
In-Reply-To: <181678.rc922617998@nixpkgs.nixlore.dev>
References: <181678@nixpkgs.nixlore.dev> <181678.rc922617998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181678#discussion_r922718825
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jack-autoconnect/default.nix b/pkgs/applications/audio/jack-autoconnect/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  buildInputs = [ qtbase libjack2 ];
> +  nativeBuildInputs = [ pkg-config qmake ];
> +
> +  installPhase = ''
> +    mkdir -p -- "$out/bin"
> +    cp -- jack_autoconnect "$out/bin"

Reason to have quotes almost always when writing shell scripts: Bash interpolates variables expanding values into multiple arguments if there are spaces. `$out` should be a single value. There is no reason to use it without quotes.

`--` is used because there are interpolated variables after it. There should be no options anymore but only positional arguments. Well, you kind of can give an argument that `$out` always starts with `/nix/store` and never with a dash. But even this I think is not totally guaranteed to hold true. I believe there are some options in Nix to have Nix Store placed somewhere else, maybe in a relative directory path? Could it be the case? This means technically directory name might start with a dash which will break the phase. I’m not sure, so I don’t see why should I intentionally change this line and take a risk. So if you keep `--` it will never go wrong like this. If you remove it you make an assumption what values will be, and that it’ll never change.

My mindset when writing Bash is to go safe by default, because Bash has bear traps everywhere. I’d rather give reasons why go unsafe than why go safe. Quotes and raw positional arguments separator is a default when interpolating variables. And there must be reasons to not use them.
