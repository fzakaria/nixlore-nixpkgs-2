From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2, zstd: Add enableStatic option
Date: Fri, 20 Oct 2023 13:17:45 +0000
Message-ID: <243161.rc1366964769@nixpkgs.nixlore.dev>
In-Reply-To: <243161.rc1320877942@nixpkgs.nixlore.dev>
References: <243161@nixpkgs.nixlore.dev> <243161.rc1320877942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243161#discussion_r1366964769
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,7 +29,7 @@ in rec {
>    cctools_ = darwin.cctools;
>  
>    # Avoid debugging larger changes for now.
> -  bzip2_ = bzip2.override (args: { linkStatic = true; });
> +  bzip2_ = bzip2.override (args: { enableStatic = true; disableShared = true; });

I believe this is what's causing the build failure:

> error: anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/tools/compression/bzip2/default.nix:1:1 called with unexpected argument 'disableShared'

https://gist.github.com/GrahamcOfBorg/a44ee77fbe87bcf23a7a1ebdb4cddc54#file-ofborg-eval-nixpkgs-unstable-jobset-L77
