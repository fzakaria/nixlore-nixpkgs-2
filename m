From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Thu, 31 Aug 2023 01:55:28 +0000
Message-ID: <251383.rc1311010364@nixpkgs.nixlore.dev>
In-Reply-To: <251383.rc1310318530@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev> <251383.rc1310318530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#discussion_r1311010364
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -33,24 +33,30 @@ buildPythonPackage rec {
> [...]
>      hexbytes
> -    ipfshttpclient
>      jsonschema
>      lru-dict
>      protobuf
>      requests
> -    websockets
> -  ] ++ lib.optionals (pythonOlder "3.8") [

And we don't need `typing-extension` in python 3.8 and above.
