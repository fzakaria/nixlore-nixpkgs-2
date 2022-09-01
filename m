From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Thu, 01 Sep 2022 15:46:31 +0000
Message-ID: <188575.rc960819581@nixpkgs.nixlore.dev>
In-Reply-To: <188575.rc960636340@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev> <188575.rc960636340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#discussion_r960819581
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -72,16 +72,9 @@ let
> [...]
> -      };
> -    });
> -  });
> +  # keep the scope, as it is used throughout the derivation and tests
> +  # this also makes potential future overrides easier
> +  pythonPackages = python3.pkgs;
>  
>  in

I am not sure what you are referring to. `sphinx` is only used to build the documentation in `preBuild`. It is neither in `nativeBuildInputs`, nor in `buildInputs`, nor in `propagatedBuildInputs`. What do you mean?
