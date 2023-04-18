From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Tue, 18 Apr 2023 00:37:06 +0000
Message-ID: <212795.rc1169379568@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166989989@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166989989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1169379568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -50,8 +52,10 @@ buildPythonPackage rec {
>      cffi
>    ] ++ [
>      rustPlatform.cargoSetupHook

> I would expect setuptooks to go into nativeBuildInputs because they are run on the build platform

I think part of the problem is that `make-rust-platform.nix` isn't using `makeScopeWithSplicing`, so the splicing mechanism isn't working properly for it.  This is one of the reasons I encourage people to avoid using `rustPlatform` whenever possible (as @Cynerd pointed out, sometimes you can't).

Personally I don't understand why we need a `rustPlatform`; it's very confusing.  If you "flatten" `rustPlatform` and `rustPlatform.rust` you get only seven attributes.  Why not just put all seven of them in `all-packages.nix` and eliminate `rustPlatform`?

Nixpkgs has a *lot* of subtle bugs when it comes to dealing with things (like `rustPlatform`) in `all-packages.nix` that are attrsets-of-packages instead of just packages.  In a perfect world we would fix those bugs, but I'm not sure that is feasible on a reasonable timeline.
