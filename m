From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/system: replace name with pname&version
Date: Thu, 29 Jul 2021 12:24:56 +0000
Message-ID: <131710.rc679101629@nixpkgs.nixlore.dev>
In-Reply-To: <131710.rc678618346@nixpkgs.nixlore.dev>
References: <131710@nixpkgs.nixlore.dev> <131710.rc678618346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131710#discussion_r679101629
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ts/default.nix b/pkgs/tools/system/ts/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    src = fetchurl {
> -    url = "http://viric.name/~viric/soft/ts/${name}.tar.gz";
> +    url = "https://viric.name/~viric/soft/ts/ts-${version}.tar.gz";

That's a good point actually.

I've also just changed that PR for other reasons. You'd have to get it from `self.public.name` because the `${pname}-${version}` applies later anyway. This was not a valid use case.

`ts-${self.version}` still seems like a good one though.
