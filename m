From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Fri, 04 Sep 2020 17:09:16 +0000
Message-ID: <96005.rc483752125@nixpkgs.nixlore.dev>
In-Reply-To: <96005.patch.5fd9e5faf815@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev> <96005.patch.5fd9e5faf815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#discussion_r483752125
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
> @@ -31,7 +34,8 @@ in stdenvNoCC.mkDerivation rec {
>    makeUInitrd = stdenvNoCC.hostPlatform.platform.kernelTarget == "uImage";
>  
>    nativeBuildInputs = [ perl cpio ]
> -    ++ stdenvNoCC.lib.optional makeUInitrd ubootTools;
> +    ++ stdenvNoCC.lib.optional makeUInitrd ubootTools

nit: we're taking lib as an arg, so we don't need to use `stdenvNoCC` to get to it :) though since this was already like this I don't think it needs to be changed in the context of this PR.
