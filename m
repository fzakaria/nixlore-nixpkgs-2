From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:05:31 +0000
Message-ID: <241537.rc1257388706@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.c7e99a323ba8@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.c7e99a323ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257388706
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/baycomp/default.nix b/pkgs/development/python-modules/baycomp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-xDRywWvXzfSITdTHPdMH5KPacJf+Scg81eiNdRQpI7A=";
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy scikit-learn matplotlib ];

```suggestion
  propagatedBuildInputs = [
    numpy
    scipy
    matplotlib
  ];
```
It seems this package doesn't need scikit-learn.
https://github.com/janezd/baycomp/blob/9fc56da7c8b56eb1dbd2df725e18606818434a20/setup.py#L23-L29
