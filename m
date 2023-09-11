From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 11 Sep 2023 22:01:17 +0000
Message-ID: <253218.rc1322114647@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1315218179@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1315218179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1322114647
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

I vote for `prismlauncher'` because it is shorter, and mentioning that the package is "unwrapped" is unnecessary considering all three usages of the identifier are close together, so it's easy to see the `prismlauncher' = prismlauncher-unwrapped.override`. 

Actually, because of that, I still stand by `package'` because there's only one package being derived here. I usually keep the "main" package as `package'` and name the others by their full name + `'`.

For now, latest commit still uses `prismlauncherFinal`.
