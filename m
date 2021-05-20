From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysmf: fix build with python 3.9
Date: Thu, 20 May 2021 18:47:55 +0000
Message-ID: <123776.rc636379115@nixpkgs.nixlore.dev>
In-Reply-To: <123776.patch.9ece3b365772@nixpkgs.nixlore.dev>
References: <123776@nixpkgs.nixlore.dev> <123776.patch.9ece3b365772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123776#discussion_r636379115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmf/default.nix b/pkgs/development/python-modules/pysmf/default.nix
> @@ -9,7 +9,11 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkg-config pytest ];
> +  postUnpack = ''
> +    rm $sourceRoot/src/smf.c
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config pytest cython ];

pytest should probably go in checkInputs, but that was an existing issue
