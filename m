From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Thu, 01 Jun 2023 19:11:38 +0000
Message-ID: <228752.rc1213568972@nixpkgs.nixlore.dev>
In-Reply-To: <228752.rc1213561993@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev> <228752.rc1213561993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#discussion_r1213568972
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
> @@ -1,17 +1,31 @@
> [...]
> -    rev = version;
> +    rev = finalAttrs.version;
>      sha256 = "sha256-Zq5gAwe9IQmknSDilFyHhSk5ZCQ8EfBOiM6Oef2WxYg=";
>    };
>  
> +  postInstall = ''
> +    mkdir -p $out/share/minizinc/solvers/
> +    ${jq}/bin/jq \

As in, make a derivation that contains just the config file?  Do you have an example that does this, by any chance?
