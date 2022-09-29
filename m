From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 29 Sep 2022 15:44:42 +0000
Message-ID: <192285.rc983716231@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982806862@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982806862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983716231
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

I have verified that inconsistency between the `version` attribute and the version set in `mix.lock` breaks the application at run time. But since these dependencies are not exposed as independent packages, I assume that not following the guidelines laid out in <https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming> may be acceptable.
