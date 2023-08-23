From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving: do not (always) depend on OMP
Date: Wed, 23 Aug 2023 07:53:33 +0000
Message-ID: <250907.rc1302627050@nixpkgs.nixlore.dev>
In-Reply-To: <250907.rc1302610313@nixpkgs.nixlore.dev>
References: <250907@nixpkgs.nixlore.dev> <250907.rc1302610313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250907#discussion_r1302627050
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
> @@ -10,31 +10,25 @@
> [...]
>  let params =
>    if lib.versionAtLeast ppxlib.version "0.20" then {
>      version = "5.2.1";
>      sha256 = "11h75dsbv3rs03pl67hdd3lbim7wjzh257ij9c75fcknbfr5ysz9";
> -    useOMP2 = true;
>    } else if lib.versionAtLeast ppxlib.version "0.15" then {
>      version = "5.1";
>      sha256 = "1i64fd7qrfzbam5hfbl01r0sx4iihsahcwqj13smmrjlnwi3nkxh";

It needs OMP, but at version 1.

`useOMP2` is false for version 5.1 and that line is rather explicit: https://github.com/ocaml-ppx/ppx_deriving/blob/v5.1/ppx_deriving.opam#L21
