From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Wed, 16 Jun 2021 20:50:19 +0000
Message-ID: <116429.rc653043098@nixpkgs.nixlore.dev>
In-Reply-To: <116429.patch.f3d3da608381@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev> <116429.patch.f3d3da608381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#discussion_r653043098
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
> @@ -1,35 +1,37 @@
> [...]
> +      xstatic-bootstrap = super.xstatic-bootstrap.overridePythonAttrs
> +        (oldAttrs: rec {
> +          version = "3.3.7.1";
> +          src = oldAttrs.src.override {
> +            inherit version;
> +            sha256 = "0cgihyjb9rg6r2ddpzbjm31y0901vyc8m9h3v0zrhxydx1w9x50c";
> +          };
> +        });

The override must be deleted. bepasty uses now boostrap4 (which is what we have in the repo)
