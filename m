From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix build without cloud support
Date: Sat, 07 Oct 2023 08:13:30 +0000
Message-ID: <258801.rc1349484943@nixpkgs.nixlore.dev>
In-Reply-To: <258801.rc1348970137@nixpkgs.nixlore.dev>
References: <258801@nixpkgs.nixlore.dev> <258801.rc1348970137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258801#discussion_r1349484943
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +, bash, curl, jemalloc, json_c, libuv, zlib, libyaml
>  , libcap, libuuid, lm_sensors, protobuf
>  , withCups ? false, cups
>  , withDBengine ? true, lz4
>  , withIpmi ? (!stdenv.isDarwin), freeipmi
>  , withNetfilter ? (!stdenv.isDarwin), libmnl, libnetfilter_acct
> -, withCloud ? (!stdenv.isDarwin), json_c
> +, withCloud ? false && (!stdenv.isDarwin)

Ups... Fixed.
