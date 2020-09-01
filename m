From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: unbreak
Date: Tue, 01 Sep 2020 06:22:01 +0000
Message-ID: <96883.rc480866788@nixpkgs.nixlore.dev>
In-Reply-To: <96883.patch.e28ef250faef@nixpkgs.nixlore.dev>
References: <96883@nixpkgs.nixlore.dev> <96883.patch.e28ef250faef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96883#discussion_r480866788
X-GitHub-Login: jonringer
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

there was a numpy abi change, this might be intentional
