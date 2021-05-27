From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.greenclip: unbreak
Date: Thu, 27 May 2021 22:13:36 +0000
Message-ID: <124593.rc641004892@nixpkgs.nixlore.dev>
In-Reply-To: <124593.rc640772648@nixpkgs.nixlore.dev>
References: <124593@nixpkgs.nixlore.dev> <124593.rc640772648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124593#discussion_r641004892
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

could I do that in this PR too ? or is it too impactful ?
