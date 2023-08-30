From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Wed, 30 Aug 2023 15:23:29 +0000
Message-ID: <251383.rc1310451448@nixpkgs.nixlore.dev>
In-Reply-To: <251383.rc1310318530@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev> <251383.rc1310318530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#discussion_r1310451448
X-GitHub-Login: hellwolf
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

I revert it back for now, since I did a quick `$ git grep pythonOlder` which suggests that there are still packages applying it for python versions that are much older.
