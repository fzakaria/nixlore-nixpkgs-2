From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Wed, 01 Feb 2023 16:16:17 +0000
Message-ID: <210190.rc1093443654@nixpkgs.nixlore.dev>
In-Reply-To: <210190.rc1091099876@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.rc1091099876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1093443654
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zram-generator.nix b/nixos/tests/zram-generator.nix
> @@ -0,0 +1,17 @@
> [...]
> +    environment.etc."systemd/zram-generator.conf".text = ''
> +      [zram0]
> +      zram-size = ram / 2
> +    '';
> +    systemd.packages = [ pkgs.zram-generator ];
> +  };
> +
> +  testScript = ''

I digged a bit into the source code. https://github.com/systemd/zram-generator/blob/5809ec853930b2ea948a18ef2407e38a585c09e2/src/setup.rs does read a `SYSTEMD_UTIL_DIR` env var set during build, and bakes that path into the binary. It uses this to call out to the `systemd-makefs` binary directly.

This gets set by the `Makefile` (by asking pkgconfig), which we seem to be invoking, and it ends up with the correct path to `systemd-makefs`.

`systemd-makefs` itself discovers `mkswap` from `$PATH`, and because `zram-generator` invokes the binary directly, not via the `systemd-mkswap@.service`, overriding the `systemd-mkswap@.service` won't help here. Looks like they don't want to change it either, because not all distros ship with a `systemd-mkswap@.service`: https://github.com/systemd/zram-generator/issues/27

Now our VM test does add `mkswap` to $PATH in an override for `systemd-zram-setup@.service`, so the `systemd-mkswap` binary invoked by `zram-generator` is able to find `mkswap`.

I think we have no choice than to override `systemd-zram-setup@.service` to fix this - either by post-massaging the `.service` file post-build, or by adding an override of that via a NixOS module. I'd personally favor a module, which could also provide a `toINI` translation of the config file.
