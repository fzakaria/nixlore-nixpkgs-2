From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix build without cloud support
Date: Sat, 07 Oct 2023 15:08:49 +0000
Message-ID: <258801.rc1349532816@nixpkgs.nixlore.dev>
In-Reply-To: <258801.patch.4b3012c59fcf@nixpkgs.nixlore.dev>
References: <258801@nixpkgs.nixlore.dev> <258801.patch.4b3012c59fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258801#discussion_r1349532816
X-GitHub-Login: RaitoBezarius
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
> +, withCloud ? false || (false && (!stdenv.isDarwin))

This makes no sense, please simplify the boolean condition:
```suggestion
, withCloud ? false
```

you should put `stdenv.isDarwin` somewhere **else**
