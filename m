From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.23.4 -> 1.25.1
Date: Tue, 06 Sep 2022 15:25:23 +0000
Message-ID: <182311.rc963848955@nixpkgs.nixlore.dev>
In-Reply-To: <182311.rc962329264@nixpkgs.nixlore.dev>
References: <182311@nixpkgs.nixlore.dev> <182311.rc962329264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182311#discussion_r963848955
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -68,7 +46,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    installPhase = ''
> +      mkdir -p $out/lib/
> +      mv libtcc.a $out/lib/
> +    '';
> +    # building the whole of tcc on darwin is broken in nixpkgs
> +    # but just building libtcc.a works fine so mark this as unbroken
> +    meta.broken = false;
> +  });

sure but again it's easier than writing out the whole override again yourself. Can't work off the `TCC_PATH`

The only sufficient alternative would be to move it back to let & add it to passthru
