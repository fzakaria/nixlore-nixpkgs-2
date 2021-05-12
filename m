From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: fix darwin
Date: Wed, 12 May 2021 16:19:15 +0000
Message-ID: <122653.rc631198950@nixpkgs.nixlore.dev>
In-Reply-To: <122653.patch.c44d893a96f3@nixpkgs.nixlore.dev>
References: <122653@nixpkgs.nixlore.dev> <122653.patch.c44d893a96f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122653#discussion_r631198950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation {
>  
>    # Add the packInstall path to the swipl pack search path
>    postPatch = ''
> -    echo "user:file_search_path(pack, '$out/lib/swipl/pack')." >> /build/$sourceRoot/boot/init.pl
> +    echo "user:file_search_path(pack, '$out/lib/swipl/pack')." >> ./boot/init.pl

```suggestion
    echo "user:file_search_path(pack, '$out/lib/swipl/pack')." >> boot/init.pl
```
