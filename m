From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanopb: 0.4.1 -> 0.4.3
Date: Thu, 29 Oct 2020 01:14:31 +0000
Message-ID: <101988.rc513852312@nixpkgs.nixlore.dev>
In-Reply-To: <101988.patch.e37914988735@nixpkgs.nixlore.dev>
References: <101988@nixpkgs.nixlore.dev> <101988.patch.e37914988735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101988#discussion_r513852312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanopb/default.nix b/pkgs/development/libraries/nanopb/default.nix
> @@ -7,53 +7,37 @@
> [...]
> -    sha256 = "16zxk42wzn519bpxf4578qn97k0h1cnbkvqqkqvka9sl0n3lz2dp";
> +    sha256 = "sha256-32YU6LfPojvEVA2Z3DRZdGzDkSpAUgo1BueC/pl9qlY=";
>    };
>  
> -  nativeBuildInputs = [ cmake python3 ];
> +  nativeBuildInputs = [ cmake python3 python3.pkgs.wrapPython ];
> +
> +  pythonPath = with python3.pkgs; [ python3.pkgs.protobuf six ];

```suggestion
  pythonPath = with python3.pkgs; [ protobuf six ];
```
