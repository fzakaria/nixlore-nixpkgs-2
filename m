From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Sat, 26 Aug 2023 00:51:49 +0000
Message-ID: <251383.rc1306271070@nixpkgs.nixlore.dev>
In-Reply-To: <251383.patch.aa3582365788@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev> <251383.patch.aa3582365788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#discussion_r1306271070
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

It would be better to put it in `passthru.optional-dependencies` rather than `propagatedBuildInputs`.
However, it will not be implicitly included in the package. @RaitoBezarius  san, what do you think?
https://github.com/ethereum/web3.py/blob/a90b963a1f09b3f2417754c5f186ae451f6fd20b/setup.py#L43-L45
