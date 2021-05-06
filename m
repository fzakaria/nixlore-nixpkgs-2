From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: 5.3.3 -> 5.4.0
Date: Thu, 06 May 2021 12:11:45 +0000
Message-ID: <121909.rc627361599@nixpkgs.nixlore.dev>
In-Reply-To: <121909.patch.8cdab19f7b5d@nixpkgs.nixlore.dev>
References: <121909@nixpkgs.nixlore.dev> <121909.patch.8cdab19f7b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121909#discussion_r627361599
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/appgate-sdp/default.nix b/pkgs/applications/networking/appgate-sdp/default.nix
> @@ -170,9 +172,14 @@ stdenv.mkDerivation rec {
>        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "$ORIGIN:$out/opt/appgate/service/:$out/opt/appgate/:${rpath}" $binary
>      done
>  
> +    # fail if there are missing dependencies
> +    ldd $out/opt/appgate/appgate | grep -i 'not found' && exit 1
> +    ldd $out/opt/appgate/service/appgateservice.bin | grep -i 'not found' && exit 1
> +    ldd $out/opt/appgate/appgate-driver | grep -i 'not found' && exit 1

☝🏻 this should ideally next time indicate missing dependency without anyone having to build the derivation
