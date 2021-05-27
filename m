From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.greenclip: unbreak
Date: Thu, 27 May 2021 16:13:18 +0000
Message-ID: <124593.rc640772648@nixpkgs.nixlore.dev>
In-Reply-To: <124593.patch.1c3ecc0cc577@nixpkgs.nixlore.dev>
References: <124593@nixpkgs.nixlore.dev> <124593.patch.1c3ecc0cc577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124593#discussion_r640772648
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -275,6 +275,7 @@ self: super: {
>    github-rest = dontCheck super.github-rest;  # test suite needs the network
>    gitlib-cmdline = dontCheck super.gitlib-cmdline;
>    GLFW-b = dontCheck super.GLFW-b;                      # https://github.com/bsl/GLFW-b/issues/50
> +  greenclip = markUnbroken (addExtraLibrary super.greenclip pkgs.xlibs.libXScrnSaver);

Could you instead remove `greenclip` from the file `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml`?

Also, do you know why this extra library is needed?  If it should actually be added to the cabal file, could you create an issue upstream?  Or if this is a library that `cabal2nix` doesn't know about, could you send a PR there?
