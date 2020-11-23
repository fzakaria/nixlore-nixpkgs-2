From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Mon, 23 Nov 2020 10:54:21 +0000
Message-ID: <92782.rc528617373@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r528617373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -1,18 +1,20 @@
> [...]
>  , CoreFoundation, IOKit, libossp_uuid
>  , curl, libcap,  libuuid, lm_sensors, zlib, fetchpatch
>  , withCups ? false, cups
>  , withDBengine ? true, libuv, lz4, judy
>  , withIpmi ? (!stdenv.isDarwin), freeipmi
>  , withNetfilter ? (!stdenv.isDarwin), libmnl, libnetfilter_acct
>  , withSsl ? true, openssl
> +, withCloud ? true, libwebsockets_3_2, json_c

The cloud is unfree and should probably not be enabled when the user does not allow unfree packages.
