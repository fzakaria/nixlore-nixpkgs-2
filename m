From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.25 -> 0.0.26
Date: Thu, 17 Aug 2023 07:18:58 +0000
Message-ID: <249381.rc1296777628@nixpkgs.nixlore.dev>
In-Reply-To: <249381.rc1296152269@nixpkgs.nixlore.dev>
References: <249381@nixpkgs.nixlore.dev> <249381.rc1296152269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249381#discussion_r1296777628
X-GitHub-Login: fgaz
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

> 1. Since `lib.optional` does more than expected. It wraps its contents into a list.

No, that's entirely expected. The docstring says: "Return a singleton list or an empty list, depending on a boolean value"

> 2. Some people consider it harmful: https://discourse.nixos.org/t/lib-optional-considered-harmful/7081

https://discourse.nixos.org/t/lib-optional-considered-harmful/7081/5

> 3. Since we are dealing with `buildInputs` which is a list containing potential more than 1 element, using the plural form `lib.optionals` seems more natural.

As you wrote, `lib.optional` _does_ return a list, so this seems like personal preference. There are no recommendations and `lib.optional` is used widely. In this case I think `optional` makes the expression more legible since it's less verbose.

> 4. I've been submitting a couple of PRs against `nixpkgs` before and some maintainers asked me to use `lib.optionals` instead of `lib.optional`.

I can somewhat understand it on new packages, but it doesn't make sense to do the change now, it's just diff noise. We can change it when and if more optional dependencies are added.
