From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minimalist iOS fixes
Date: Wed, 20 Jan 2021 16:50:30 +0000
Message-ID: <110101.rc561119742@nixpkgs.nixlore.dev>
In-Reply-To: <110101.patch.b766673c6fac@nixpkgs.nixlore.dev>
References: <110101@nixpkgs.nixlore.dev> <110101.patch.b766673c6fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110101#discussion_r561119742
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11869,6 +11870,7 @@ in
>      # Can only do this is in the native case, otherwise we might get infinite
>      # recursion if `targetPackages.stdenv.cc.cc` itself uses `gccForLibs`.
>        then targetPackages.stdenv.cc.cc
> +    else if targetPlatform.isiOS then null

Instead, could you add this condition to https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L64. This way we can keep the android / ios stuff in one place.
