From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 09 Sep 2022 18:38:23 +0000
Message-ID: <189318.rc967367020@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc967355193@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc967355193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r967367020
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -34,6 +34,10 @@
>  # instead of printing warnings for eg options with missing descriptions (which may be lost
>  # by nix build unless -L is given), emit errors instead and fail the build
>  , warningsAreErrors ? true
> +# render directly from markdown instead of going through a docbook intermediate stage.
> +# currently this only forbids using docbook in option docs, it does not yet render
> +# directly from markdown.
> +, renderFromMD ? false

It is very misleading though. How about having such a proposed `allowDocbook` and if we later allow markdown rendering, we can introduce another option `renderBackend = "docbook"/"markdown"`. Then if "markdown" is chosen, `allowDocbook` is forcibly set to "error" or `null` (indicating `docbook` is not even detected anymore, so the option doesn't make sense)
