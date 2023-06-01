From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Thu, 01 Jun 2023 10:40:38 +0000
Message-ID: <229309.rc1212959151@nixpkgs.nixlore.dev>
In-Reply-To: <229309.rc1181878155@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev> <229309.rc1181878155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#discussion_r1212959151
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -17,24 +17,28 @@ let
> [...]
> +      "tracing-forest-0.1.5" = "sha256-L6auSKB4DCnZBZpx7spiikhSOD6i1W3erc3zjn+26Ao=";
>      };
>    };
>  
>    KANIDM_BUILD_PROFILE = "release_nixos_${arch}";
>  
> +  patches = [
> +    ./cpu-opt-level.patch

Went fetchpatching the referenced commit, given that this is what went upstream.
