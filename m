From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.Pyro4: disable on Python >= 3.11
Date: Tue, 24 Jan 2023 15:54:11 +0000
Message-ID: <212433.rc1085531237@nixpkgs.nixlore.dev>
In-Reply-To: <212433.patch.744ce872f1e6@nixpkgs.nixlore.dev>
References: <212433@nixpkgs.nixlore.dev> <212433.patch.744ce872f1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212433#discussion_r1085531237
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro4/default.nix b/pkgs/development/python-modules/pyro4/default.nix
> @@ -1,20 +1,22 @@
> [...]
>    pname = "pyro4";
>    version = "4.82";
>    format = "setuptools";
>  
> -  disabled = isPy27;
> +  # No support Python >= 3.11
> +  # https://github.com/irmen/Pyro4/issues/246
> +  disabled = pythonAtLeast "3.11";

Shouldn't we disable only after the first issue with Python 3.11 has been found?
