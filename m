From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Sun, 27 Aug 2023 12:37:31 +0000
Message-ID: <251383.rc1306658283@nixpkgs.nixlore.dev>
In-Reply-To: <251383.rc1306271070@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev> <251383.rc1306271070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#discussion_r1306658283
X-GitHub-Login: natsukium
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

This section should be helpful.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-add-optional-dependencies-python-optional-dependencies
