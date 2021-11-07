From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Sun, 07 Nov 2021 01:59:49 +0000
Message-ID: <144955.rc744190491@nixpkgs.nixlore.dev>
In-Reply-To: <144955.rc744189830@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev> <144955.rc744189830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#discussion_r744190491
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pur/default.nix b/pkgs/development/python-modules/pur/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      click = self.callPackage ../../../development/python-modules/click/7.nix { };
> +    };
> +  };
> +in
> +with py.pkgs;

Maybe we should have a `python3Packages.click_7` and make this package use `click_7` instead of `click`, so if other packages needs this in the future they can just use the same input.

However I am not sure how we decide if we will expose something on `pkgs/top-level/python-packages.nix`. Maybe @SuperSandro2000 can help us here.
