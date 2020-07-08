From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-tool: Init at unstable-2020-05-19
Date: Wed, 08 Jul 2020 06:39:22 +0000
Message-ID: <92657.rc451315531@nixpkgs.nixlore.dev>
In-Reply-To: <92657.patch.cc1fadf581a0@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev> <92657.patch.cc1fadf581a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657#discussion_r451315531
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libusb1 boost autoconf libtool automake ];
> +
> +  configurePhase = ''
> +    ./bootstrap
> +    ./configure prefix=$out
> +  '';

Did you check whether `autoreconfHook` works? To test this:

* Remove `configurePhase`
* Remove `autoconf`, `libtool`, and `automake` from the dependencies.
* Add `autoreconfHook` to `nativeBuildInputs`
