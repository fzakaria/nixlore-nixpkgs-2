From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 09 Sep 2022 18:22:03 +0000
Message-ID: <189318.rc967355193@nixpkgs.nixlore.dev>
In-Reply-To: <189318.patch.7542c8053577@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.patch.7542c8053577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r967355193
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

Why is this flag called `renderFromMD` when it doesn't do that? If it just warns for docbook shouldn't it be called something like `allowDocbook = true/"warn"/"error"`?
