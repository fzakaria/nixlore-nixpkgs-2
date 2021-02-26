From: "underhood" <underhood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Fri, 26 Feb 2021 18:26:24 +0000
Message-ID: <92782.rc583834062@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467494038@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467494038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r583834062
X-GitHub-Login: underhood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -57,18 +60,20 @@ in stdenv.mkDerivation rec {
>      ''}
>    '';
>  
> -  preConfigure = optionalString (!stdenv.isDarwin) ''
> +  preConfigure = optionalString withCloud ''
> +    mkdir -p externaldeps
> +    cp -r "${mosquitto}/lib" externaldeps/mosquitto;
> +    cp -r "${libwebsockets_3_2}/lib" externaldeps/libwebsockets;

@leotaku hi, you are right I am pushing for the new implementation of the link as you mentioned. Called `ACLK-NG`, 

It started originally as a skunkworks project, now it is starting to take shape and we plan to merge it ASAP.
While it works already it will take some time to weatherproof it and catch all possible bugs (It is a huge change and a lot of code written). This is the motive why originally it will be released as a fallback _(in case ACLK-Legacy cannot be built e.g. due to missing custom mosquito lib)_, with the possibility to enforce its use by passing `--aclk-ng` to the installer.

The main motivation to do this for me was to enable full-featured Netdata in every distribution package manager (e.g. remove the need for bundling libraries and other "hacky" things). As a side effect, it also seems to perform better (throughput doesn't drop with latency as was the case with Legacy).
