From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Thu, 05 Oct 2023 04:38:31 +0000
Message-ID: <253218.rc1346771659@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1341785065@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1341785065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1346771659
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -21,44 +25,74 @@
> [...]
>  , gamemodeSupport ? stdenv.isLinux
>  , textToSpeechSupport ? stdenv.isLinux
> +
> +# The flag `withWaylandGLFW` enables runtime-checking of `WAYLAND_DISPLAY`;
> +# if the option is enabled, a patched version of GLFW will be added to
> +# `LD_LIBRARY_PATH` so that the launcher can use the correct one
> +# depending on the desktop environment used.
> +, withWaylandGLFW ? false

This is the weirdest nitpick you've made so far and I have never seen formatting like that (indented comment lines) in any Nix code before. Since this is Nixpkgs, I'm going to follow the same style of the rest of the files in this repository.

If you're going to review like this, please include some evidence as to why your preferences are the most correct.
