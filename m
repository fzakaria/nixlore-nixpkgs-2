From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.web3: update to 6.3.0
Date: Fri, 05 May 2023 14:35:53 +0000
Message-ID: <230065.rc1186174251@nixpkgs.nixlore.dev>
In-Reply-To: <230065.rc1186165510@nixpkgs.nixlore.dev>
References: <230065@nixpkgs.nixlore.dev> <230065.rc1186165510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230065#discussion_r1186174251
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -72,6 +72,10 @@ buildPythonPackage rec {
>  
>    doCheck = false;
>  
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "types-protobuf==3.19.13" "types-protobuf"

oh but that `pythonRelaxDeps` seem not affecting the `extras_require .linter` in https://github.com/ethereum/web3.py/blob/main/setup.py

I  am not familiar with nix python packaging yet.
