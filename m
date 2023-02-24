From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Fri, 24 Feb 2023 10:58:10 +0000
Message-ID: <217243.rc1116826040@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.b2c0a997ebe2@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.b2c0a997ebe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1116826040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -30,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
>  
> +  # We allow `hello.src` to be used in tests and examples.
> +  passthru.src = finalAttrs.src;

and I think we should move all those tests out of hello and not abuse it as a testing package.
