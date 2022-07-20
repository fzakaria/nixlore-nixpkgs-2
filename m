From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 20:51:12 +0000
Message-ID: <182015.rc926043580@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc925997449@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc925997449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r926043580
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "unclechu";
> +    repo = "MIDI-Trigger";
> +    rev = "v${version}";
> +    sha256 = "sha256-tMnN8mTd6Bm46ZIDy0JPSVe77xCZws2XwQLQexDWPgU=";
> +  };
> +
> +  nativeBuildInputs = [ gnumake pkg-config gcc ];

@K900 Darwin builder failed with:
```
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/wns6kkf93d55703pssdwz2dj0ws5pfvf-bash-5.1-p16/bin/bash BUILD_DIR=.
       > mkdir --parent -- "." "."/interface
       > gcc -std=c99 -fPIC -DPIC src/rms.c -c -o "."/rms.o
       > /nix/store/wns6kkf93d55703pssdwz2dj0ws5pfvf-bash-5.1-p16/bin/bash: line 1: gcc: command not found
       > make: *** [Makefile:43: rms.o] Error 127
       For full logs, run 'nix log /nix/store/bbwv7cxjm395z033g8kak5hbgzyrwh3a-midi-trigger-0.0.4.drv'.
```

See https://github.com/NixOS/nixpkgs/pull/182015/checks?check_run_id=7437688907

I think it’s because `clang` is the default for macs? So it seems it doesn’t hold true that `stdenv` always includes GCC?
