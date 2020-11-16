From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Mon, 16 Nov 2020 14:52:15 +0000
Message-ID: <92782.rc524325487@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r524325487
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -57,18 +60,22 @@ in stdenv.mkDerivation rec {
>      ''}
>    '';
>  
> -  preConfigure = optionalString (!stdenv.isDarwin) ''
> +  preConfigure = optionalString withCloud ''
> +    mkdir -p externaldeps
> +    cp -r "${mosquitto}/lib" externaldeps/mosquitto;
> +    cp -r "${libwebsockets_3_2}/lib" externaldeps/libwebsockets;

The build process also wants `libwebsockets`' include files. I'd do something like this:
```
mkdir -p externaldeps/libwebsockets
cp -r ${libwebsockets_3_2}/lib/* externaldeps/libwebsockets/
cp -r ${libwebsockets_3_2}/include externaldeps/libwebsockets/include
```
Although, as https://github.com/netdata/netdata/pull/9984 has been merged. it might be worth waiting for it, instead of hacking this.
