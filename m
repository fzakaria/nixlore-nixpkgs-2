From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 22:26:34 +0000
Message-ID: <253218.rc1315218179@nixpkgs.nixlore.dev>
In-Reply-To: <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315218179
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

i think `final` would be a better name here, as it doesn't conflict with something in nixpkgs scope and is more representative of it being the *final* package after being overriden
