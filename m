From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Fri, 24 Feb 2023 13:02:21 +0000
Message-ID: <217243.rc1116969674@nixpkgs.nixlore.dev>
In-Reply-To: <217243.rc1116826040@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.rc1116826040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1116969674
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

hello is used in many guides to demonstrate how all of the nix tools work. It is great for this because it is small and still can do something. Also it is probably not installed on most systems. If we move all the tests out of it we know that those guides continue to work and can test whatever because it will not affect those.
