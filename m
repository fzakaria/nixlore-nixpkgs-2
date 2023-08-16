From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.25 -> 0.0.26
Date: Wed, 16 Aug 2023 16:27:09 +0000
Message-ID: <249381.rc1296161192@nixpkgs.nixlore.dev>
In-Reply-To: <249381.rc1296152269@nixpkgs.nixlore.dev>
References: <249381@nixpkgs.nixlore.dev> <249381.rc1296152269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249381#discussion_r1296161192
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
> @@ -58,9 +58,15 @@ stdenv.mkDerivation rec {
>      #postgresql
>      #libpqxx
>      #mosquitto
> -  ] ++ lib.optional stdenv.isLinux wayland-protocols
> -    ++ lib.optionals stdenv.isDarwin [ Carbon CoreServices OpenCL ]
> -    ++ lib.optional (!stdenv.isDarwin) opencl-headers;
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland-protocols

Hi!

For many reasons:

1. Since `lib.optional` does more than expected. It wraps its contents into a list. This adds an extra cognitive load for newcomers.
2. Some people consider it harmful: https://discourse.nixos.org/t/lib-optional-considered-harmful/7081
3. Since we are dealing with `buildInputs` which is a list containing potential more than 1 element, using the plural form `lib.optionals` seems more natural.
4. Using `lib.optionals` allows you to add more than one element after the condition. If you try to do the same with `lib.optional`, you might end up with lists within lists.
5. I've been submitting a couple of PRs against `nixpkgs` before and some maintainers asked me to use `lib.optionals` instead of `lib.optional`.
