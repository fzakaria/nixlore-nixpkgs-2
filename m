From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use stdenv libc++ on Darwin
Date: Sat, 05 Aug 2023 00:15:23 +0000
Message-ID: <245641.rc1284921070@nixpkgs.nixlore.dev>
In-Reply-To: <245641.rc1284875762@nixpkgs.nixlore.dev>
References: <245641@nixpkgs.nixlore.dev> <245641.rc1284875762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245641#discussion_r1284921070
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -2,11 +2,16 @@
> [...]
>  , llvmPackages_15
>  , overrideCC
>  }:
>  
>  let
> +  libcxx = if lib.versionAtLeast llvmPackages.release_version "15"
> +    then llvmPackages.libcxx
> +    else llvmPackages_15.libcxx;

That’s probably a leftover from a previous draft of the changes. I dropped it in the update I just pushed.
