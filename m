From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: 1.6.0 -> 1.7.1
Date: Tue, 19 Oct 2021 13:17:37 +0000
Message-ID: <140622.rc731855744@nixpkgs.nixlore.dev>
In-Reply-To: <140622.patch.2b39d083ba5e@nixpkgs.nixlore.dev>
References: <140622@nixpkgs.nixlore.dev> <140622.patch.2b39d083ba5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140622#discussion_r731855744
X-GitHub-Login: SuperSandro2000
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

```suggestion
  buildInputs = [ asio boost hwloc gperftools ];
```

> I don't think I understand... could you explain what you mean by top-level?

See https://www.github.com/NixOS/nixpkgs/blob/ced3db168bec6fc8394fd994b4e5b310af7704ff/pkgs/top-level/all-packages.nix#L21152 for an example

```nix
rippled = callPackage ../servers/rippled {
  boost = boost17x;
};
```

```nix
hpx = callPackage ../development/libraries/hpx {
  boost = boost17x;
  asio = asio.override { inherit boost; };
};
```
