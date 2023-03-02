From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Thu, 02 Mar 2023 11:37:51 +0000
Message-ID: <179701.c1451728566@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1451728566
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the link. My Mac is `aarch64`. I found this, which _sounds_ like it is for this purpose? https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder

That looks like exactly what we need! It looks like it runs a linux VM as a (local) remote builder.

> This is the error I see, even with `darwin.builder` running—which appears to be working, as `direnv` sees it as an option when building local environments.
> 
> ```
> % nix-build nixos -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64.nix -A config.system.build.sdImage
> error: assertion '(stdenv).isLinux' failed
> 
>        at /Users/ryanbooker/Developer/foss/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:72:1:
> 
>            71|
>            72| assert stdenv.isLinux;
>              | ^
>            73|
> (use '--show-trace' to show detailed location information)
> ```

Hmm, it looks like your not using the Linux VM as a remote builder for some reason... When you say `direnv` sees it as an option for building local environments, what do you mean exactly?
