From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postman: add darwin packages
Date: Sun, 20 Mar 2022 18:44:08 +0000
Message-ID: <164697.rc830657573@nixpkgs.nixlore.dev>
In-Reply-To: <164697.rc830069912@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev> <164697.rc830069912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697#discussion_r830657573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/darwin.nix b/pkgs/development/web/postman/darwin.nix
> @@ -0,0 +1,50 @@
> [...]
> +      sha256 = "sha256-EtTf17LS18zC3JMbSoyZGGHuIcwGN3Q15XOhVqeh7C4=";
> +    };
> +
> +    x86_64-darwin = {
> +      arch = "64";
> +      sha256 = "sha256-kTgbqGPgOn5dyjL/IMl3hg2+VUfB+jpPJsqXof8UL+c=";
> +    };
> +  }."${stdenvNoCC.hostPlatform.system}";

> Is meta.platforms not already blocking unsupported systems from building?

Yes, but it also needs to eval on other platforms. If this `or` is missing a syntax error would be thrown.
