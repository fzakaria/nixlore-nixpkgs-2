From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Wed, 07 Dec 2022 07:58:35 +0000
Message-ID: <204626.rc1041874457@nixpkgs.nixlore.dev>
In-Reply-To: <204626.rc1039846504@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.rc1039846504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1041874457
X-GitHub-Login: fricklerhandwerk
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

@winterqt not sure what you mean there. How would you reword the sentence?

@figsoda why would one have to paste the tools themselves into Nixpkgs? They could be a build dependency like any other, and come from anywhere. The problem here is that they will produce files which will have to be read during evaluation, which constitutes IFD. To work around that, you'll have to paste *those files* into Nixpkgs and check them into version control.
