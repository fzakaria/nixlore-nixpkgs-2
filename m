From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Thu, 14 Sep 2023 08:46:57 +0000
Message-ID: <253218.rc1325601847@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1325529259@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1325529259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1325601847
X-GitHub-Login: Scrumplex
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

`with` usually just means that something is shipped with something. Not necessarily that it replaces something.
