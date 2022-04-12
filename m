From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Tue, 12 Apr 2022 03:07:17 +0000
Message-ID: <161162.rc847903087@nixpkgs.nixlore.dev>
In-Reply-To: <161162.rc847788748@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev> <161162.rc847788748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#discussion_r847903087
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,6 +116,7 @@ stdenv.mkDerivation {
>    patchFlags = [];
>  
>    patches = patches
> +  ++ optional stdenv.hostPlatform.isMips64 ./mips64-context.patch

Good point.  The patch actually came from boost-context, and is in boost-1.70, which I should have conditionalized for.

I have updated this commit to get the patch from the boost-official github repo's version history, and apply it (on all platforms) only to pre-1.70 versions.
