From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyftdi: 0.51.2 -> 0.52.0
Date: Wed, 30 Dec 2020 18:56:52 +0000
Message-ID: <107982.rc550294702@nixpkgs.nixlore.dev>
In-Reply-To: <107982.patch.4c2edb86f266@nixpkgs.nixlore.dev>
References: <107982@nixpkgs.nixlore.dev> <107982.patch.4c2edb86f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107982#discussion_r550294702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyftdi/default.nix b/pkgs/development/python-modules/pyftdi/default.nix
> @@ -1,21 +1,30 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [ pyusb pyserial ];
>  
>    pythonImportsCheck = [ "pyftdi" ];
>  
> +  # tests requires access to the serial port
> +  doCheck = false;

```suggestion
  # tests requires access to the serial port
  doCheck = false;
  pythonImportsCheck = [ "pyftdi" ];
```
