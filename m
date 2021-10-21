From: "msimberg" <msimberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: 1.6.0 -> 1.7.1
Date: Thu, 21 Oct 2021 09:49:54 +0000
Message-ID: <140622.rc733509927@nixpkgs.nixlore.dev>
In-Reply-To: <140622.rc731855744@nixpkgs.nixlore.dev>
References: <140622@nixpkgs.nixlore.dev> <140622.rc731855744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140622#discussion_r733509927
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

All right, apologies for the simple questions...

In
```
hpx = callPackage ../development/libraries/hpx { };
  boost = boost17x;
  asio = asio.override { inherit boost; };
};
```
`inherit boost;` gives me `boost16x`, which in my understanding is the correct behaviour, since the set is not `rec`. Or am I holding it wrong? Making it `rec` also doesn't seem to be good because of `asio` then referring to itself.

```
  hpx = callPackage ../development/libraries/hpx
    (let boost = boost17x; in { asio = asio.override { inherit boost; }; });
```
gives me the right thing, but I don't know if there's a more idiomatic way to express it?
