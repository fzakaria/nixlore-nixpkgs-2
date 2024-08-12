From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 12 Aug 2024 17:42:39 +0000
Message-ID: <214906.rc1714162689@nixpkgs.nixlore.dev>
In-Reply-To: <214906.patch.efaee7c99bfe@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev> <214906.patch.efaee7c99bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#discussion_r1714162689
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  depsBuildBuild = [ pkg-config ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    pkg-config
> +    ninja
> +  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) wayland-scanner;

I'm tempted to test if this is really still necessary (how come we can build native wayland-scanner without a prebuilt wayland-scanner, but the cross wayland-scanner requires a prebuilt native wayland-scanner)

Nit:

`optionals cond [ x ]` over `optional cond x` because this prevents the accidental `optional cond [ x ]`
