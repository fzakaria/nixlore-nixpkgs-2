From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-unstable: 2023-04-14 -> 2023-06-24
Date: Sun, 25 Jun 2023 05:26:05 +0000
Message-ID: <232600.rc1241038634@nixpkgs.nixlore.dev>
In-Reply-To: <232600.rc1241026207@nixpkgs.nixlore.dev>
References: <232600@nixpkgs.nixlore.dev> <232600.rc1241026207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232600#discussion_r1241038634
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -165,10 +164,23 @@ stdenv.mkDerivation rec {
>    ++ optional (withNgspice) libngspice
>    ++ optional (debug) valgrind;
>  
> +  # some ngspice tests attempt to write to $HOME/.cache/
> +  XDG_CACHE_HOME = "$TMP";
> +  # failing tests still attempt to create $HOME though
> +  # and the CLI tests seem to also use $HOME...
> +  HOME = "$TMP";

`HOME` is indeed sufficient, thanks for the fresh eyes

and they haven't unified their use to `XDG_CACHE_HOME` in the mean time,
so that alone hasn't become sufficient again in the mean time
(i've submitted a question about their intentions around these)
