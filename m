From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Tue, 02 May 2023 06:12:01 +0000
Message-ID: <229309.rc1182122949@nixpkgs.nixlore.dev>
In-Reply-To: <229309.rc1181878155@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev> <229309.rc1181878155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#discussion_r1182122949
X-GitHub-Login: bjornfor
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

Maybe we should drop the patch and use CPU optimization `none` instead?
