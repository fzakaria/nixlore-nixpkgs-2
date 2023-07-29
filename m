From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 29 Jul 2023 04:22:56 +0000
Message-ID: <244326.rc1278231828@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1278197650@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1278197650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1278231828
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/patches/make.patch b/pkgs/applications/misc/rtfm/patches/make.patch
> @@ -0,0 +1,30 @@
> [...]
> ++++ b/Makefile	2023-07-19 12:13:44.627168135 +0300
> +@@ -4,8 +4,7 @@
> + all: configure .WAIT rtfm docsets
> + 
> + configure:
> +-	shards install
> +-	./bin/gi-crystal
> ++	gi-crystal

> How about copying the gi-crystal derivation into the current rtfm directory and then use it ?

This is exactly what I did when packing `gi-crystal`. But I actually automated this action so as not to do it constantly for different packages. 

I think that's better, don't you?

https://github.com/NixOS/nixpkgs/pull/243914/files#diff-1a3ec3be7dadadd498d82613b7eaba4d02f11f8470913c5cbdb7d54932c63954R53
