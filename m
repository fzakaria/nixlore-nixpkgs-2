From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eth-hash: fix build
Date: Thu, 02 Feb 2023 16:25:03 +0000
Message-ID: <213680.rc1094767273@nixpkgs.nixlore.dev>
In-Reply-To: <213680.patch.ea43ffa1107c@nixpkgs.nixlore.dev>
References: <213680@nixpkgs.nixlore.dev> <213680.patch.ea43ffa1107c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213680#discussion_r1094767273
X-GitHub-Login: SuperSandro2000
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

We only really support python 3.10 and 3.11 right now, so we could also drop pysha3 in the future.
