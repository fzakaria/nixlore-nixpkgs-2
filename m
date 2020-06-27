From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: enable on darwin
Date: Sat, 27 Jun 2020 18:26:13 +0000
Message-ID: <91637.rc446553511@nixpkgs.nixlore.dev>
In-Reply-To: <91637.rc446517253@nixpkgs.nixlore.dev>
References: <91637@nixpkgs.nixlore.dev> <91637.rc446517253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91637#discussion_r446553511
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
> @@ -23,7 +24,15 @@ stdenv.mkDerivation {
> [...]
>    ];
> 
> -  buildInputs = [ ncurses xlibsWrapper bzip2 zlib openssl spidermonkey gpm ]
> +  postPatch = (stdenv.lib.optional stdenv.isDarwin) ''
> +    patch -p0 < ${fetchpatch {
> +      url = "https://raw.githubusercontent.com/macports/macports-ports/72bed7749e76b9092ddd8d9fe2d8449c5afb1d71/www/elinks/files/patch-perl.diff";
> +      sha256 = "14q9hk3kg2n2r5b062hvrladp7b4yzysvhq07903w9kpg4zdbyqh";
> +    }}

I've already tried to do it in such a way, it doesn't work for me:
```
patching sources
applying patch /nix/store/gfls3ypbdalhaihpdsfcpy5av4x3ambq-gc-init.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|Fix libgc initialization in the presence of Guile 2.0.
|
|--- elinks-0.12pre5/src/main/main.c    2009-07-07 14:23:17.000000000 +0200
|+++ elinks-0.12pre5/src/main/main.c    2011-04-28 23:20:15.000000000 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
```
