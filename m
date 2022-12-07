From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Wed, 07 Dec 2022 15:37:16 +0000
Message-ID: <204626.rc1042362615@nixpkgs.nixlore.dev>
In-Reply-To: <204626.rc1039846504@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.rc1039846504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1042362615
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

Ah okay, sorry. I was unaware that there is no explicit intermediate step that would allow avoiding IFD. Removed the sentence as suggested. I think it's irrelevant here that using them without IFD would require a fork. Well, of course, anything can be done if one rewrites the tool.

I hope this is correct now?
