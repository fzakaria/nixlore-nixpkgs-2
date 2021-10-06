From: "msimberg" <msimberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: 1.6.0 -> 1.7.1
Date: Wed, 06 Oct 2021 09:05:38 +0000
Message-ID: <140622.rc723037133@nixpkgs.nixlore.dev>
In-Reply-To: <140622.rc722323983@nixpkgs.nixlore.dev>
References: <140622@nixpkgs.nixlore.dev> <140622.rc722323983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140622#discussion_r723037133
X-GitHub-Login: msimberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hpx/default.nix b/pkgs/development/libraries/hpx/default.nix
> @@ -1,17 +1,19 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-Fkntfk5AaWtS1x0fXfLSWW/9tvKcCBi1COqgNxurPmk=";
> +    sha256 = "1knx7kr8iw4b7nh116ygd00y68y84jjb4fj58jkay7n5qlrxh604";
>    };
>  
> -  buildInputs = [ boost hwloc gperftools ];
> +  buildInputs =
> +    [ (asio.override { boost = boost175; }) boost175 hwloc gperftools ];

Thanks! I've updated this part. Calling the overridden `asio` just `asio` did not work (recursive definition). Did I misunderstand what you were aiming for or is it ok the way I've updated it?
