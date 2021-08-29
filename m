From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Sun, 29 Aug 2021 17:56:47 +0000
Message-ID: <135832.rc698049591@nixpkgs.nixlore.dev>
In-Reply-To: <135832.rc698047187@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev> <135832.rc698047187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r698049591
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
> @@ -1,14 +1,26 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "e2c3ed82c3a04317df5102addafe89652b0876bc6c6265f5dd4c3efaf02315e8";
>    };
>  
> +  preCheck = ''
> +    sed -i '/addopts/d' pyproject.toml

It deletes pytest arguments.

https://github.com/Kozea/Pyphen/blob/master/pyproject.toml#L48
