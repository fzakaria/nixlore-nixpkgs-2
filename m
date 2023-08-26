From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Sat, 26 Aug 2023 08:35:02 +0000
Message-ID: <251383.rc1306378994@nixpkgs.nixlore.dev>
In-Reply-To: <251383.rc1306271070@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev> <251383.rc1306271070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#discussion_r1306378994
X-GitHub-Login: hellwolf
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

I just read what's https://ryantm.github.io/nixpkgs/stdenv/stdenv/#var-stdenv-passthru about, it seems quite fitting. Since the ipfshttpclient is more like a runtime plugin, instead of a build-time dependency.
