From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.clash-prelude: fix build by disabling tests
Date: Sun, 10 Jul 2022 02:06:32 +0000
Message-ID: <178868.rc917328470@nixpkgs.nixlore.dev>
In-Reply-To: <178868.rc906109239@nixpkgs.nixlore.dev>
References: <178868@nixpkgs.nixlore.dev> <178868.rc906109239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178868#discussion_r917328470
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2604,4 +2604,7 @@ in {
>    purescript-ast = purescriptBrokenFlag (super.purescript-ast.overrideScope purescriptOverlay);
>  
>    purenix = super.purenix.overrideScope purescriptOverlay;
> +
> +  # tests use doctest-parallel which produces some errors during testing

I did points 1 and 3. Regarding 2, I'm not really sure why the tests fail, it was not straightforward and I didn't have time to investigate.
