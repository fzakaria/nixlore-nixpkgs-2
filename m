From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Sat, 29 May 2021 19:15:14 +0000
Message-ID: <121601.rc641974689@nixpkgs.nixlore.dev>
In-Reply-To: <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r641974689
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +    # Move docs and examples
> +    mkdir -p $out/share
> +    mv $out/JLink/Doc $out/share/docs
> +    mv $out/JLink/Samples $out/share/examples
> +
> +    # Move udev rule
> +    mkdir -p $out/lib/udev/rules.d

Also the `.so` files should be exposed, so that for example `nrfjprog` can find them:
```suggestion
    mkdir -p $out/lib/udev/rules.d
    ln -s $out/JLink/*.so* $out/lib
```
