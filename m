From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-miio: fix build
Date: Sun, 04 Oct 2020 22:27:31 +0000
Message-ID: <99585.rc499295468@nixpkgs.nixlore.dev>
In-Reply-To: <99585.patch.fbb0517aa3d2@nixpkgs.nixlore.dev>
References: <99585@nixpkgs.nixlore.dev> <99585.patch.fbb0517aa3d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99585#discussion_r499295468
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
> @@ -22,10 +24,20 @@ buildPythonPackage rec {
> [...]
> +      --replace "pytz>=2019.3,<2020.0" "pytz" \
> +      --replace "cryptography>=2.9,<3.0" "cryptography" \
> +      --replace "zeroconf>=0.25.1,<0.26.0" "zeroconf"
> +  '';
> +
>    checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ appdirs click construct cryptography zeroconf attrs pytz tqdm netifaces ];
> +  propagatedBuildInputs = [ appdirs click construct cryptography zeroconf attrs pytz tqdm netifaces croniter importlib-metadata ];

importlib-metadata is only needed python<=3.7
```suggestion
  propagatedBuildInputs = [ appdirs click construct cryptography zeroconf attrs pytz tqdm netifaces croniter ]
    ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
```
