From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Tue, 05 Sep 2023 06:45:37 +0000
Message-ID: <253218.rc1315440898@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1315218179@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1315218179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315440898
X-GitHub-Login: Scrumplex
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

I would argue `final` `prev` `super` and `self` are all bad choices as those are used in the context of overlays and overrides, so the meaning wouldn't translate well here.

`prismlauncher-unwrapped'` is fine, I guess
