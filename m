From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Fri, 29 Sep 2023 20:55:31 +0000
Message-ID: <253218.rc1341785065@nixpkgs.nixlore.dev>
In-Reply-To: <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1341785065
X-GitHub-Login: getchoo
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

```suggestion
  # The flag `withWaylandGLFW` enables runtime-checking of `WAYLAND_DISPLAY`;
  # if the option is enabled, a patched version of GLFW will be added to
  # `LD_LIBRARY_PATH` so that the launcher can use the correct one
  # depending on the desktop environment used.
, withWaylandGLFW ? false
```

minor formatting nitpick, otherwise lgtm
