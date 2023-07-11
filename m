From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 11 Jul 2023 14:19:32 +0000
Message-ID: <185825.rc1259811818@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc1235266654@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc1235266654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1259811818
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    buildFlags = [ "qcc-rel" ];
> +
> +    buildInputs = [
> +      zlib
> +    ];
> +
> +    description = "User friendly QuakeC compiler";
> +  } // attrs);

It does indeed not work, but the failure is:

```
-> % nix build .#pkgsCross.aarch64-multiplatform.fteqw
error: builder for '/nix/store/b0x2bsy8b3xp9zayv2gfw6si9vrr1cfq-timidity-aarch64-unknown-linux-gnu-2.15.0.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/vawcrrz8cjrh1xgi4xdycar5i9wzy4f3-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: jack_a.c:(.text+0x890): undefined reference to `jack_get_ports'
       > /nix/store/vawcrrz8cjrh1xgi4xdycar5i9wzy4f3-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: jack_a.c:(.text+0x8b8): undefined reference to `jack_port_name'
       > /nix/store/vawcrrz8cjrh1xgi4xdycar5i9wzy4f3-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: jack_a.c:(.text+0x8c8): undefined reference to `jack_connect'
       > /nix/store/vawcrrz8cjrh1xgi4xdycar5i9wzy4f3-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: jack_a.c:(.text+0x940): undefined reference to `jack_client_close'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:1583: timidity] Error 1
       > make[2]: Leaving directory '/build/TiMidity++-2.15.0/timidity'
       > make[1]: *** [Makefile:386: all-recursive] Error 1
       > make[1]: Leaving directory '/build/TiMidity++-2.15.0'
       > make: *** [Makefile:325: all] Error 2
       For full logs, run 'nix log /nix/store/b0x2bsy8b3xp9zayv2gfw6si9vrr1cfq-timidity-aarch64-unknown-linux-gnu-2.15.0.drv'.
error: 1 dependencies of derivation '/nix/store/a05sj6041pfj3dmnd29qqa9qfjn016wx-SDL2_mixer-aarch64-unknown-linux-gnu-2.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/466kp4l5ik7v1wigz5v5c6jf01cadrg0-fteqw-aarch64-unknown-linux-gnu-unstable-2022-08-09.drv' failed to build
```

Not quite what I expected, nor am I experienced enough to know how I would even begin to resolve this issue..
