From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Fri, 28 Oct 2022 20:34:03 +0000
Message-ID: <190960.rc1008452318@nixpkgs.nixlore.dev>
In-Reply-To: <190960.patch.e09449491576@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.patch.e09449491576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r1008452318
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -259,6 +262,55 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        };
> +      }
> +      takes as input a mapping from schema path to variable name.
> +      For example `{ "org.gnome.evolution" = "EVOLUTION_SCHEMA_PATH"; }`
> +      hardcodes looking for `org.gnome.evolution` into `@EVOLUTION_SCHEMA_PATH@`.
> +      All schemas must be listed.
> +    */
> +    mkHardcodeGsettingsPatch = { src, glib-schema-to-var }:

I do not feel very well about bloating the glib expression even more but the only other sorta relevant place is `gnome` package set and that is not ideal either. :woman_shrugging:
