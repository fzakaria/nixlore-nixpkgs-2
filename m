From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Sun, 27 Aug 2023 15:18:51 +0000
Message-ID: <251383.rc1306682044@nixpkgs.nixlore.dev>
In-Reply-To: <251383.rc1306271070@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev> <251383.rc1306271070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#discussion_r1306682044
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -42,12 +43,13 @@ buildPythonPackage rec {
> [...]
> -    ipfshttpclient
>      jsonschema
>      lru-dict
>      protobuf
>      requests
>      websockets
> +  ] ++ lib.optionals (!stdenv.isDarwin) [
> +    ipfshttpclient # ipfshttpclient is broken on darwin

Apologies for the delay in response, I removed myself as a maintainer of web3 as I do not have further time to spare on it.
From my memory, the IPFS stuff was quite broken when I last time checked, I would not bother too much on it until you have a need for it.
