From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eth-hash: fix build
Date: Fri, 19 May 2023 14:23:02 +0000
Message-ID: <213680.rc1199024384@nixpkgs.nixlore.dev>
In-Reply-To: <213680.rc1094767273@nixpkgs.nixlore.dev>
References: <213680@nixpkgs.nixlore.dev> <213680.rc1094767273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213680#discussion_r1199024384
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -31,7 +32,7 @@ buildPythonPackage rec {
>  
>    passthru.optional-dependencies = {
>      pycryptodome = [ pycryptodome ];
> -    pysha3 = [ pysha3 ];
> +    pysha3 = if pythonOlder "3.9" then [ pysha3 ] else [ safe-pysha3 ];

#232845
