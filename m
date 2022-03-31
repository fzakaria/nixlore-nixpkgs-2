From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: skip configure-time getaddrinfo-too-low check on mips64
Date: Thu, 31 Mar 2022 22:46:43 +0000
Message-ID: <161177.rc840086535@nixpkgs.nixlore.dev>
In-Reply-To: <161177.patch.aeb47faee2a3@nixpkgs.nixlore.dev>
References: <161177@nixpkgs.nixlore.dev> <161177.patch.aeb47faee2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161177#discussion_r840086535
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0pbahkj43rx7rmv2x40mf5p3g3x9d6i2sz7pzglarf54w5ghd2j1";
>    };
>  
> +  nativeBuildInputs = if stdenv.hostPlatform.isMips64 then [ autoreconfHook ] else [];

```suggestion
  nativeBuildInputs = lib.optional stdenv.hostPlatform.isMips64 autoreconfHook;
```
