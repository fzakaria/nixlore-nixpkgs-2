From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.greenclip: unbreak
Date: Thu, 27 May 2021 18:02:48 +0000
Message-ID: <124593.rc640851856@nixpkgs.nixlore.dev>
In-Reply-To: <124593.rc640772648@nixpkgs.nixlore.dev>
References: <124593@nixpkgs.nixlore.dev> <124593.rc640772648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124593#discussion_r640851856
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -275,6 +275,7 @@ self: super: {
>    github-rest = dontCheck super.github-rest;  # test suite needs the network
>    gitlib-cmdline = dontCheck super.gitlib-cmdline;
>    GLFW-b = dontCheck super.GLFW-b;                      # https://github.com/bsl/GLFW-b/issues/50
> +  greenclip = markUnbroken (addExtraLibrary super.greenclip pkgs.xlibs.libXScrnSaver);

this seems like a valid dependency https://github.com/erebe/greenclip/issues/110. I've submitted https://github.com/NixOS/cabal2nix/pull/496 : when this last PR is merged, when can I expect that version of cabal2nix to be usable from nixpkgs ?
