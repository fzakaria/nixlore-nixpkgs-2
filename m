From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sat, 08 Aug 2020 19:22:39 +0000
Message-ID: <92782.rc467496054@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467494038@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467494038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r467496054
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

Checking out [other distros](https://repology.org/project/netdata/versions) ([Alpine](https://git.alpinelinux.org/aports/tree/community/netdata/APKBUILD?id=f93e8f772f3f3159b2949e1204c0fef088d3e461), [Arch](https://github.com/archlinux/svntogit-community/blob/a84c9447c2b93762da1def55a9e68ece85804e8c/trunk/PKGBUILD), [Debian](https://salsa.debian.org/debian/netdata/-/tree/562c9e5891f3f8707d164415e97bbcf084a40c65/debian/patches/debian), [Fedora](https://src.fedoraproject.org/rpms/netdata/tree/29d0c3896dca10eeb331154e587e0dca2834dc0f), [Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/net-analyzer/netdata/netdata-1.23.2.ebuild?id=2eb0beba59cc05194c330ad0178a589f1605e902#n98)) I found a relevant issue:

https://github.com/netdata/netdata/issues/8961
