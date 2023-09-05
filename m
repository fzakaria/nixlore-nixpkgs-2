From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Tue, 05 Sep 2023 12:04:54 +0000
Message-ID: <253218.rc1315799153@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1315218179@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1315218179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315799153
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -21,71 +24,83 @@
> [...]
>  }:
> +
> +assert lib.assertMsg (waylandSupport -> stdenv.isLinux) "waylandSupport is only available on Linux";
> +assert lib.assertMsg (waylandSupport -> shellWrapper) "waylandSupport requires shellWrapper";
> +
>  let
> -  prismlauncherFinal = prismlauncher-unwrapped.override {
> +  super = prismlauncher-unwrapped.override {

> In the context of the wrapper, we are evaluating what would be final or self.

yes for `prismlauncher`, but not for `prismlauncher-unwrapped`. the post-override version of it we use is the `final` of `prismlauncher-unwrapped` in the context of this expression - just as it would be in an overlay for example. i can see why there could be confusion and debate over this though, so maybe changing it to `prismlauncher-unwrapped'` would be good. it'd make it more apparent what exactly in nixpkgs we're referencing, while also being a pretty unopinionated name
