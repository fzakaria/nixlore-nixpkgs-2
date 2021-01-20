From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minimalist iOS fixes
Date: Wed, 20 Jan 2021 21:13:43 +0000
Message-ID: <110101.rc561307529@nixpkgs.nixlore.dev>
In-Reply-To: <110101.rc561119742@nixpkgs.nixlore.dev>
References: <110101@nixpkgs.nixlore.dev> <110101.rc561119742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110101#discussion_r561307529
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

So gccForLibs is just the gcc c++ and other runtime libraries. You shouldn’t need these on iOS where libc++ is provided.
