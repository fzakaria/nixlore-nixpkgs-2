From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.portalocker: 1.7.0 -> 2.3.0
Date: Tue, 29 Jun 2021 08:44:21 +0000
Message-ID: <128562.rc660408432@nixpkgs.nixlore.dev>
In-Reply-To: <128562.patch.e0d5231718dd@nixpkgs.nixlore.dev>
References: <128562@nixpkgs.nixlore.dev> <128562.patch.e0d5231718dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128562#discussion_r660408432
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msal-extensions/default.nix b/pkgs/development/python-modules/msal-extensions/default.nix
> @@ -25,6 +25,13 @@ buildPythonPackage rec {
>      pathlib2
>    ];
>  
> +  # upstream doesn't update this requirement probably because they use pip
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "portalocker~=1.0" "portalocker" \
> +      --replace "portalocker~=1.6" "portalocker"

We don't care about Windows.
