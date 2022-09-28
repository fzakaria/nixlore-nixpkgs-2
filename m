From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy_models: add updateScript
Date: Wed, 28 Sep 2022 23:06:08 +0000
Message-ID: <186633.rc982929405@nixpkgs.nixlore.dev>
In-Reply-To: <186633.rc967485577@nixpkgs.nixlore.dev>
References: <186633@nixpkgs.nixlore.dev> <186633.rc967485577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186633#discussion_r982929405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -31,6 +31,8 @@
>  
>  buildPythonPackage rec {
>    pname = "spacy";
> +  # when updating also run the update script for the models
> +  # nix-shell maintainers/scripts/update.nix --argstr package python3Packages.spacy_models.en_core_web_sm

If a package has no update script r-ryantm tries to use some default methods. 

I think you need to add an updater for spacy which would probably be nix-update.
