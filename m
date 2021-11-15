From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: fix package
Date: Mon, 15 Nov 2021 12:22:09 +0000
Message-ID: <145738.rc749277397@nixpkgs.nixlore.dev>
In-Reply-To: <145738.rc748750684@nixpkgs.nixlore.dev>
References: <145738@nixpkgs.nixlore.dev> <145738.rc748750684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145738#discussion_r749277397
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
> @@ -30,12 +30,12 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      sed -i Makefile -e 's|^OBJS=|OBJS=$(EXTRA_OBJS) |'
> +    makeFlags+=("CC=$CC")

This should work out of preConfigure:
```
makeFlags = [ "CC:=$(CC)" ];
```
