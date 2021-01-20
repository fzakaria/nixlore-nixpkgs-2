From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minimalist iOS fixes
Date: Wed, 20 Jan 2021 16:41:07 +0000
Message-ID: <110101.rc561113194@nixpkgs.nixlore.dev>
In-Reply-To: <110101.patch.b766673c6fac@nixpkgs.nixlore.dev>
References: <110101@nixpkgs.nixlore.dev> <110101.patch.b766673c6fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110101#discussion_r561113194
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11624,6 +11624,7 @@ in
>    bingrep = callPackage ../development/tools/analysis/bingrep { };
>  
>    binutils-unwrapped = callPackage ../development/tools/misc/binutils {
> +    autoreconfHook = if targetPlatform.isiOS then autoreconfHook269 else autoreconfHook;

This is annoying! When do you need to build binutils-unwrapped?
