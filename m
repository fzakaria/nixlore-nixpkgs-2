From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy_models: add updateScript
Date: Sat, 01 Oct 2022 14:56:20 +0000
Message-ID: <186633.rc985109011@nixpkgs.nixlore.dev>
In-Reply-To: <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
References: <186633@nixpkgs.nixlore.dev> <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186633#discussion_r985109011
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10366,7 +10366,7 @@ in {
>  
>    spacy-loggers = callPackage ../development/python-modules/spacy-loggers { };
>  
> -  spacy_models = callPackage ../development/python-modules/spacy/models.nix { };
> +  spacy_models = callPackage ../development/python-modules/spacy/models.nix { inherit (pkgs) jq; };

Weirdly, when calling the updateScript of spacy_models `jq` got interpreted as `python3Packages.jq`. This is the best fix I could think of.
