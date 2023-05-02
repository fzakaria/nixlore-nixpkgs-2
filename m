From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Tue, 02 May 2023 13:34:11 +0000
Message-ID: <229309.rc1182556397@nixpkgs.nixlore.dev>
In-Reply-To: <229309.rc1181878155@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev> <229309.rc1181878155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#discussion_r1182556397
X-GitHub-Login: erictapen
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

Yeah, that sounds easier to me tbh. If anybody cares a lot about performance, they could always reintroduce a solution again.
