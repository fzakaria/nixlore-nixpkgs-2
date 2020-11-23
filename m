From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Mon, 23 Nov 2020 12:52:03 +0000
Message-ID: <92782.rc528681008@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc528617373@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc528617373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r528681008
X-GitHub-Login: leotaku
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

I can confirm that the client-side Netdata code is 100% Open Source while the server-side is not. Nixpkgs already contains other packages with this same arrangement (hercules-ci-agent, cachix and the GitHub CLI, just from the top of my head) and they are generally considered "free".
