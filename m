From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sat, 08 Aug 2020 18:58:28 +0000
Message-ID: <92782.rc467494038@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r467494038
X-GitHub-Login: jtojnar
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

Ugh https://github.com/netdata/netdata/blob/3d33eea007967ffe70f7918e6b617366cb34dd28/CMakeLists.txt#L916-L925

Does not someone (some other distro, pull request on the repo) have a patch that would allow using shared library from the system?
