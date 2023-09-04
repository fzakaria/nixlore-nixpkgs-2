From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 23:22:50 +0000
Message-ID: <253218.rc1315228551@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1315218179@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1315218179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315228551
X-GitHub-Login: spikespaz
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

`final` is a bad name, because it is not final. In the context of the wrapper, we are evaluating what would be `final` or `self`.

`super` is the most accurate name, because it's the package we're wrapping. `packageSuper` is also another accurate name.

Which of these options do you like best?

- `packageSuper` (super because it is the "original" from the context of the wrapper)
- `package'` (prime because it is derived from the original)
- `prismlauncher'` (ditto)
- `unwrappedPackage`
