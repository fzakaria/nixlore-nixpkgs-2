From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Mon, 11 Apr 2022 22:24:37 +0000
Message-ID: <161162.rc847788748@nixpkgs.nixlore.dev>
In-Reply-To: <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev> <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#discussion_r847788748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,6 +116,7 @@ stdenv.mkDerivation {
>    patchFlags = [];
>  
>    patches = patches
> +  ++ optional stdenv.hostPlatform.isMips64 ./mips64-context.patch

I think we should always apply this to make sure the patch works in the future and less maintenance is on you. If you take a look at the other patches they are mostly specific to boost version ranges.

Also where did you find the patch? Is there a source we can mention?
