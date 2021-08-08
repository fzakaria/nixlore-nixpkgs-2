From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Sun, 08 Aug 2021 16:02:23 +0000
Message-ID: <131970.rc684795513@nixpkgs.nixlore.dev>
In-Reply-To: <131970.patch.a1a34f71dc47@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.patch.a1a34f71dc47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r684795513
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,23 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fastnlo_toolkit";
> -  version = "2.3.1pre-2411";
> +  rev = "2823";

This declares a bash variable `$rev`. I don't suppose the build process needs that? Please move it into `passthru` if you need it, or remove it.

Is it a tag or a short commit hash? If it's a tag, please rename it to `tag`. If it's a short commit hash, please make it longer, so the fetcher won't run into an ambiguous commit hash error as upstream development continues.
