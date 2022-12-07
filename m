From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Wed, 07 Dec 2022 14:03:57 +0000
Message-ID: <204626.rc1042245202@nixpkgs.nixlore.dev>
In-Reply-To: <204626.rc1039846504@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.rc1039846504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1042245202
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -330,21 +330,25 @@ mkYarnPackage rec {
> [...]
> 
> -## Outside of nixpkgs {#javascript-outside-nixpkgs}
> +## Outside of Nixpkgs {#javascript-outside-nixpkgs}
> 
> -There are some other options available that can't be used inside nixpkgs. Those other options are written in Nix. Importing them in nixpkgs will require moving the source code into nixpkgs. Using [Import From Derivation](https://nixos.wiki/wiki/Import_From_Derivation) is not allowed in Hydra at present. If you are packaging something outside nixpkgs, those can be considered
> +There are some other tools available, which are written in the Nix language.
> +These that can't be used inside Nixpkgs because they require [Import From Derivation](#ssec-import-from-derivation), which is not allowed in Nixpkgs.
> +Using them in Nixpkgs requires checking the intermediate build results into version control.

I feel like we're all talking about different things here.

@figsoda is talking about how we can't use them from their VCS repos without IFD, which is true -- but nothing would stop us from copying them over to here, and developing them further here.

I'm talking about how both mentioned tools require the use of IFD anyways, because they depend on parsing files in the source repository to generate the required Nix expressions. I think my angle is the better one to specify in the docs (over the "intermediate build artifacts" wording), since it's not something we can work around without copying source files from all packages.

I hope that makes sense 😅
