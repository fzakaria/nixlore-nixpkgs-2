From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:39:20 +0000
Message-ID: <148006.rc759194017@nixpkgs.nixlore.dev>
In-Reply-To: <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r759194017
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -437,34 +500,16 @@ rec {
> [...]
> -
> -    propagatedBuildInputs = [ antlr-runtime_4_7 ];
> +    repository = "https://boothen.github.io/Json-Eclipse-Plugin";
> +    installableUnits = [
> +      { id = "jsonedit-feature.feature.group"; version = version; }
> +      { id = "org.antlr.v4.feature.group"; version = "4.7.1"; }
> +    ];
> +    hash = "sha256:0af5d26lw1yxck5w73wkv57fpjx49pcx58gpflbrbxl3m5pc6js1";

As mentioned in the root comment of the PR, this change was needed due to peculiarities with the antlr dependency. I think it makes a good case that the new system is easier to use though!
