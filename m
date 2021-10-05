From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: 1.6.0 -> 1.7.1
Date: Tue, 05 Oct 2021 14:52:10 +0000
Message-ID: <140622.rc722323983@nixpkgs.nixlore.dev>
In-Reply-To: <140622.patch.2b39d083ba5e@nixpkgs.nixlore.dev>
References: <140622@nixpkgs.nixlore.dev> <140622.patch.2b39d083ba5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140622#discussion_r722323983
X-GitHub-Login: SuperSandro2000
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

```suggestion
  buildInputs = [ asio boost175 hwloc gperftools ];
```

and move the rest to top-level with something like

```nix
{
  asio = asio.override { boost = boost175; };
  boost = boost175;
}
```
