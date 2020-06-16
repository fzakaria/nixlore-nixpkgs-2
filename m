From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantalaimon: fix build
Date: Tue, 16 Jun 2020 10:46:43 +0000
Message-ID: <89694.rc440758275@nixpkgs.nixlore.dev>
In-Reply-To: <89694.rc440450967@nixpkgs.nixlore.dev>
References: <89694@nixpkgs.nixlore.dev> <89694.rc440450967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89694#discussion_r440758275
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asynctest/default.nix b/pkgs/development/python-modules/asynctest/default.nix
> @@ -17,9 +17,10 @@ buildPythonPackage rec {
> [...]
>  
> -  checkPhase = ''
> -    ${python.interpreter} -m unittest test
> -  '';
> +  # tests are failing with python >=3.8 and upstream has not fixed it for several months
> +  # https://github.com/Martiusweb/asynctest/issues/132
> +  # https://github.com/Martiusweb/asynctest/issues/149
> +  doCheck = false;

done
