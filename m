From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 12 Jun 2023 23:51:12 +0000
Message-ID: <234615.rc1227349206@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.fb52d5df8669@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.fb52d5df8669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227349206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -213,21 +248,33 @@ rec {
> [...]
> +            else head path}"."${head path}" = value;
> +        }]) attrs);
> +
> +  # mkKeyValueDefault wrapper that handles dconf INI quirks.
> +  # The main differences of the format is that it requires strings to be quoted.
> +  mkDconfKeyValue = mkKeyValueDefault { mkValueString = v: toString (lib.gvariant.mkValue v); } "=";
> +
> +  # Generates INI in dconf keyfile style.

Probably a good idea to link the docs: https://help.gnome.org/admin/system-admin-guide/stable/dconf-keyfiles.html.en
