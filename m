From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtrace: init at 2.33-50
Date: Wed, 10 Nov 2021 19:21:51 +0000
Message-ID: <142799.rc746917260@nixpkgs.nixlore.dev>
In-Reply-To: <142799.patch.02bce71cab92@nixpkgs.nixlore.dev>
References: <142799@nixpkgs.nixlore.dev> <142799.patch.02bce71cab92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142799#discussion_r746917260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/mtrace.nix b/pkgs/development/libraries/glibc/mtrace.nix
> @@ -0,0 +1,38 @@
> [...]
> +glibc.overrideAttrs ({ meta ? {}, ... }: {
> +  pname = "glibc-mtrace";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir malloc
> +    make -C ../glibc-${glibc.minorRelease}/malloc objdir=`pwd` `pwd`/malloc/mtrace;

We use ``$()`` instead of backticks and instead of executing pwd twice we can access $PWD.
