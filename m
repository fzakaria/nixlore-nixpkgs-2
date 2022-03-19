From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postman: add darwin packages
Date: Sat, 19 Mar 2022 17:20:22 +0000
Message-ID: <164697.rc830506973@nixpkgs.nixlore.dev>
In-Reply-To: <164697.rc830069710@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev> <164697.rc830069710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697#discussion_r830506973
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/darwin.nix b/pkgs/development/web/postman/darwin.nix
> @@ -0,0 +1,50 @@
> +{ stdenvNoCC
> +, fetchurl
> +, unzip
> +, pname
> +, version
> +, meta
> +, ...

It's sort of a catch-all for unexpected attributes.

Using it in a shell or such is fine, but for expressions added to the `nixpkgs` tree, we want to be explicit, so we don't want to use `...` here.

See [this](https://nixos.wiki/wiki/Nix_Expression_Language#Accepting_unexpected_attributes_in_argument_set) page on the Wiki for more information.
