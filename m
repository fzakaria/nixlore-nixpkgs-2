From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sat, 29 Aug 2020 16:34:19 +0000
Message-ID: <94637.rc479666501@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc478064478@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc478064478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r479666501
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -145,7 +145,7 @@ stdenv.mkDerivation {
>          ln -s $ldPath/${targetPrefix}as $out/bin/${targetPrefix}as
>        fi
>  
> -    '' + (if !useMacosReexportHack then ''
> +    '' + (if !useMacosReexportHack then optionalString (!targetPlatform.isDarwin) ''

I think I didn't express this clearly enough: The binutils wrapper for `ld` on darwin, as installed in the unpatched state, is broken:

``` sh
# Running in nixpkgs with this change backed out:
$ nix-build . -A binutils
these paths will be fetched (7.63 MiB download, 47.08 MiB unpacked):
  /nix/store/4z8l6d7p2l31xfwypg2i7ykjar7r3n0x-gettext-0.21
  /nix/store/6an46yg377ccqs5w9na64xmdcp6f2ic4-coreutils-8.31
  /nix/store/8p0g4jqxq1hwr0417miw5chdwkwxqlxn-libc++-7.1.0
  /nix/store/g0cpzdibxd83lzlcyl16zgwa0f95lp4y-libc++abi-7.1.0
  /nix/store/jh5jyg67b9frbvpc08jziqf5n2mnkx8v-libiconv-osx-10.12.6
  /nix/store/k31hbn227zp0pp21lygbh73p1111da6m-binutils-2.31.1
  /nix/store/lnxj6hqrwvi9q55lzk6c5mgy8aw27zq5-zlib-1.2.11
  /nix/store/nb9givrwj0m1jbjf65x4g4i6y1n7pjf0-Libsystem-osx-10.12.6
  /nix/store/pyw7sdlm0pc8a9pl4wfv6bn40igy6c1n-gmp-6.2.0
  /nix/store/qkw4ib1kapm28avkz902p8vicpglg8rv-expand-response-params
  /nix/store/r5p4a9xaa7hf3pdal0zkhc23m609shqn-bash-4.4-p23
  /nix/store/rkca4cz1caays8yc7nfq5c0b3pg97y06-binutils-wrapper-2.31.1
copying path '/nix/store/nb9givrwj0m1jbjf65x4g4i6y1n7pjf0-Libsystem-osx-10.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/r5p4a9xaa7hf3pdal0zkhc23m609shqn-bash-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/qkw4ib1kapm28avkz902p8vicpglg8rv-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/g0cpzdibxd83lzlcyl16zgwa0f95lp4y-libc++abi-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jh5jyg67b9frbvpc08jziqf5n2mnkx8v-libiconv-osx-10.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/8p0g4jqxq1hwr0417miw5chdwkwxqlxn-libc++-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lnxj6hqrwvi9q55lzk6c5mgy8aw27zq5-zlib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/4z8l6d7p2l31xfwypg2i7ykjar7r3n0x-gettext-0.21' from 'https://cache.nixos.org'...
copying path '/nix/store/pyw7sdlm0pc8a9pl4wfv6bn40igy6c1n-gmp-6.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k31hbn227zp0pp21lygbh73p1111da6m-binutils-2.31.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6an46yg377ccqs5w9na64xmdcp6f2ic4-coreutils-8.31' from 'https://cache.nixos.org'...
copying path '/nix/store/rkca4cz1caays8yc7nfq5c0b3pg97y06-binutils-wrapper-2.31.1' from 'https://cache.nixos.org'...
/nix/store/rkca4cz1caays8yc7nfq5c0b3pg97y06-binutils-wrapper-2.31.1
$ ./result/bin/ld
./result/bin/ld: line 207: /nix/store/k31hbn227zp0pp21lygbh73p1111da6m-binutils-2.31.1/bin/ld: No such file or directory
```

That is, on Darwin it installs a wrapper script that clutters up $PATH but doesn't operate correctly because the thing it wraps doesn't exist.

I'm happy to back this diff out (it's immaterial to whether gccemacs works), but I do think binutils as installed on Darwin results in a misleading wrapper, which this change was mean to address.
