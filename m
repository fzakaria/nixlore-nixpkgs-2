From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Fri, 26 Feb 2021 16:43:57 +0000
Message-ID: <92782.rc583771603@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467494038@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467494038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r583771603
X-GitHub-Login: leotaku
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

[According to one of the developers](https://github.com/netdata/netdata/issues/8961#issuecomment-762337210), Netdata will soon be using a new implementation of the [Agent-Cloud-Link](https://github.com/netdata/netdata/pull/10315) which would only require unpatched and common dependencies (JSON-C and OpenSSL). I would be more than happy to modify this PR when this change lands, or if it could be agreed to merge this PR in its current "hackish" state, open a new PR to then fix these issues.
