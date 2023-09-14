From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Thu, 14 Sep 2023 08:24:43 +0000
Message-ID: <253218.rc1325571741@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1325529259@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1325529259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1325571741
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -21,10 +25,28 @@
> [...]
>  , gamemodeSupport ? stdenv.isLinux
>  , textToSpeechSupport ? stdenv.isLinux
> +
> +# The flag `waylandSupport` enables runtime-checking of `WAYLAND_DISPLAY`;
> +# if the option is enabled, a patched version of GLFW will be added to
> +# `LD_LIBRARY_PATH` so that the launcher can use the correct one
> +# depending on the desktop environment used.
> +, waylandSupport ? false

What if there are other features down the line that may depend on this option?

It would make more sense to have a generic option, that affects all features in this category.

If you think that there is no possibility of anything else ever depending on that flag, we can rename it. I agree that the name you provided would make the most sense, but also was thinking about the future.
