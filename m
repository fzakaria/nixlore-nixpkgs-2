From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Mon, 23 Nov 2020 12:25:12 +0000
Message-ID: <92782.rc528666491@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc528617373@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc528617373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r528666491
X-GitHub-Login: rissson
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

If I understand correctly the agent-side of the cloud code is released under GPLv3, whereas the server part of Netdata Cloud isn't released at all.
