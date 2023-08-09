From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: deprecate useHardenedMalloc
Date: Wed, 09 Aug 2023 20:43:41 +0000
Message-ID: <248040.rc1289175458@nixpkgs.nixlore.dev>
In-Reply-To: <248040.rc1289124051@nixpkgs.nixlore.dev>
References: <248040@nixpkgs.nixlore.dev> <248040.rc1289124051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248040#discussion_r1289175458
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -56,7 +56,10 @@
>  , extraPrefs ? ""
>  }:
>  
> -let
> +lib.warnIf (useHardenedMalloc != false)

I've used `useHardenedMalloc == true` here. That check also works when the value is `null`.
