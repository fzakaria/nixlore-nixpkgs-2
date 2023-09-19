From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.tinycc-musl: init at 0.9.27
Date: Tue, 19 Sep 2023 01:30:17 +0000
Message-ID: <255797.rc1329450730@nixpkgs.nixlore.dev>
In-Reply-To: <255797.rc1328304778@nixpkgs.nixlore.dev>
References: <255797@nixpkgs.nixlore.dev> <255797.rc1328304778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255797#discussion_r1329450730
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -144,9 +144,14 @@ lib.makeScope
>      mes = lib.recurseIntoAttrs (callPackage ./mes { });
>      mes-libc = callPackage ./mes/libc.nix { };
>  
> +    musl11 = callPackage ./musl/1.1.nix {
> +      bash = bash_2_05;

The only busybox-based bootstrap project I know of is [bootstrap-from-tcc](https://github.com/ZilchOS/bootstrap-from-tcc) and none that have experimented with compiling it against mes-libc. Once you're out of mes-libc it's pretty much just as easy to compile bash+sed+grep as busybox. Amusingly we /do/ have a busybox-like tool in the bootstrap already, `heirloom`, but it's only needed as a sed implementation in a few places where meslibc-sed fails and before we can build glibc-sed. Once we switch sed to musl it will not be needed anymore and likely will be removed. 

The real game-changer to look out for is `gash` and `gash-utils`, the set of core utilities Guix uses written in scheme/guile. Work is underway to simplify it for the mes interpreter as well as improvements to mes with necessary features.
