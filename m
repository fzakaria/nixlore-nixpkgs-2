From: "msimberg" <msimberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: 1.6.0 -> 1.7.1
Date: Thu, 21 Oct 2021 12:18:24 +0000
Message-ID: <140622.rc733616158@nixpkgs.nixlore.dev>
In-Reply-To: <140622.rc731855744@nixpkgs.nixlore.dev>
References: <140622@nixpkgs.nixlore.dev> <140622.rc731855744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140622#discussion_r733616158
X-GitHub-Login: msimberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hpx/default.nix b/pkgs/development/libraries/hpx/default.nix
> @@ -1,17 +1,20 @@
> [...]
> -    sha256 = "sha256-Fkntfk5AaWtS1x0fXfLSWW/9tvKcCBi1COqgNxurPmk=";
> +    sha256 = "1knx7kr8iw4b7nh116ygd00y68y84jjb4fj58jkay7n5qlrxh604";
>    };
>  
> -  buildInputs = [ boost hwloc gperftools ];
> +  boost = boost175;
> +  asio_override = asio.override { boost = boost175; };
> +  buildInputs = [ asio_override boost hwloc gperftools ];

Updated. Hopefully it looks better now.
