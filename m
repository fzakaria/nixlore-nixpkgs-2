From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 29 Sep 2022 13:31:38 +0000
Message-ID: <192285.rc983547827@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982806862@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982806862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983547827
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +          hash = "sha256-sbo9Kcp2oT05o2GAF+IgziLPYmCkWgBfFMBCytmqg3Y=";
> +        };
> +
> +        beamDeps = with final; [ nimble_parsec ];
> +      };
> +      temple = beamPackages.buildMix rec {
> +        name = "temple";
> +        version = "0.9.0-rc.0";

I fear that in this case it might create an issue with the versions provided in the `mix.exs` and `mix.lock` files.

For the Akkoma build itself (through `beamPackages.mixRelease`) the version strings must be consistent and Elixir does not permit the format required by the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming): <https://hexdocs.pm/elixir/1.12/Version.html>

I will check whether the same constraint applies to the dependencies built with `beamPackages.buildMix`.

If using the version as given in the `mix.lock` file is not acceptable, I could try to specify it in a semver‐compatible manner (like `0.9.0-nixpkgs-2022-08-18` for example) and patch the `mix.lock` file accordingly.
