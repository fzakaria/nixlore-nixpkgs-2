From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Mon, 07 Nov 2022 19:38:04 +0000
Message-ID: <189099.rc1015826240@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1015826240
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/dconf.nix b/lib/dconf.nix
> @@ -0,0 +1,15 @@
> [...]
> +# This module contains helpers for the `programs.dconf` NixOS module
> +
> +rec {
> +  types = {
> +    tuple = "_tuple";
> +  };
> +
> +  mkTuple = first: second: {

[Tuples in GVariant](https://docs.gtk.org/glib/gvariant-format-strings.html#tuples) support other lengths than pairs. Maybe looks at home-manager for inspiration: https://github.com/nix-community/home-manager/blob/886675991b643b701a33f533443db165c70692d1/modules/lib/gvariant.nix#L129
