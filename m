From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy_models: add updateScript
Date: Thu, 15 Sep 2022 15:29:52 +0000
Message-ID: <186633.rc972137681@nixpkgs.nixlore.dev>
In-Reply-To: <186633.rc967485577@nixpkgs.nixlore.dev>
References: <186633@nixpkgs.nixlore.dev> <186633.rc967485577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186633#discussion_r972137681
X-GitHub-Login: MoritzBoehme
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

How can I call the update script for the models from the spacy update script?
I also noticed that without an update script spacy is updated correctly, probably because it inherits an update script.
How could one retain the old script and call the second one, so both spacy and its models get updated?
