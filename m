From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackagesExtensions: override all Python package sets at once
Date: Wed, 20 Jul 2022 12:13:43 +0000
Message-ID: <91850.rc925532315@nixpkgs.nixlore.dev>
In-Reply-To: <91850.patch.c9c200fc9b9e@nixpkgs.nixlore.dev>
References: <91850@nixpkgs.nixlore.dev> <91850.patch.c9c200fc9b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91850#discussion_r925532315
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -133,6 +134,19 @@ let
>      # test-overrideScope = let
>      #  myPackages = python.pkgs.overrideScope extension;
>      # in assert myPackages.foobar == myPackages.numpy; myPackages.python.withPackages(ps: with ps; [ foobar ]);
> +  } // lib.optionalAttrs (python ? pythonAttr) {
> +    # Test applying overrides using pythonPackagesOverlays.
> +    # Test is commented out because we should not use pkgs.extend in Nixpkgs

This test doesn't look commented out. I think it would be fine to test it like this, `.extend` isn't a huge cost I'm pretty sure
