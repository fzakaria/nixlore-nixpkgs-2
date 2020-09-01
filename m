From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: unbreak
Date: Tue, 01 Sep 2020 13:46:10 +0000
Message-ID: <96883.rc481149497@nixpkgs.nixlore.dev>
In-Reply-To: <96883.rc480866788@nixpkgs.nixlore.dev>
References: <96883@nixpkgs.nixlore.dev> <96883.rc480866788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96883#discussion_r481149497
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -48,6 +48,15 @@ buildPythonPackage rec {
> [...]
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "freezegun~=0.3.15" "freezegun" \
> +      --replace "matplotlib~=3.0" "matplotlib" \
> +      --replace "networkx~=2.4" "networkx" \
> +      --replace "numpy~=1.16, < 1.19" "numpy" \

Fair, but this isn't the right format anyways so it doesn't do anything (should be ``numpy~=1.16,<1.19``) and I tested it working against master with ``numpy==1.19.1``. I'm OK removing the line, but I'm just trying to avoid as many version conflicts as possible so I don't have to update this package every time matplotlib/networkx/numpy update.
