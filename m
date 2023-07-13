From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Thu, 13 Jul 2023 12:43:00 +0000
Message-ID: <238378.rc1262504139@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1260282060@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1260282060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1262504139
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omorfi/default.nix b/pkgs/development/python-modules/omorfi/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  inherit (pkgs.omorfi) src version;
> +
> +  pname = "omorfi";
> +  doCheck = false;
> +  propagatedBuildInputs = [
> +    hfst-python
> +  ];
> +  sourceRoot = "source/src/python";

The tests don't run due to some broken imports like this https://github.com/flammie/omorfi/blob/main/src/python/omorfi/entryguessing/plurale_tantum.py#L20

We could either keep the tests disabled or patch all of those faulty imports. The latter is probably better since those modules are exported in `omorfi-python` as well.
