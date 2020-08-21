From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: build from source
Date: Fri, 21 Aug 2020 05:34:08 +0000
Message-ID: <95848.rc474417779@nixpkgs.nixlore.dev>
In-Reply-To: <95848.patch.b0cab4542d7d@nixpkgs.nixlore.dev>
References: <95848@nixpkgs.nixlore.dev> <95848.patch.b0cab4542d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95848#discussion_r474417779
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
> @@ -1,27 +1,72 @@
> [...]
> -stdenvNoCC.mkDerivation {
> -  name = "binary-relibc-latest";
> +let
> +  rpath = stdenvNoCC.lib.makeLibraryPath [
> +    buildPackages.stdenv.cc.libc
> +    "$out"
> +  ];
> +  bootstrapCrossRust = stdenvNoCC.mkDerivation {

I would normally be pedantic and say this should be ~~`stdenvNoCC.mkDerivation`~~ `buildPackages.stdenvNoCC.mkDerivation` (and then you could probably just use `autoPatchelfHook` too), but I think this is about to be replaced in the other PRs so I am not oo concerned :).

Feel free to open another PR if you think this might last more than a few days, though.
