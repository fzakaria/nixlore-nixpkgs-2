From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 14 Oct 2022 21:46:25 +0000
Message-ID: <192548.rc996179483@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc996072861@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc996072861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r996179483
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -80,12 +93,18 @@ stdenv.mkDerivation rec {
>    ];
>  
>    nativeBuildInputs = [
> +    autoconf # TODO: try removing after updating

Because `io` fails to build otherwise:
```
[...]
checking for working vfork... (cached) yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating gen/pkgconfig.h
Running 'make' 'clean' 
rm -rf bin/x86_64-pc-linux-gnu-default64-kv8 gen
Running 'make' 
autoheader not available, proceeding with stale config.h
touch gen/pkgconfig.h.in
touch: cannot touch 'gen/pkgconfig.h.in': No such file or directory
make: *** [Makefile.gappkg:194: gen/pkgconfig.h.in] Error 1
```
I think you fixed this in https://github.com/gap-system/gap/pull/5070 but I haven't checked to be sure.
