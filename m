From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Wed, 14 Jun 2023 13:44:49 +0000
Message-ID: <234615.rc1229647166@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227409709@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227409709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1229647166
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,181 @@
> [...]
> +  isDictionaryEntry = hasPrefix "{";
> +  isMaybe = hasPrefix "m";
> +  isTuple = hasPrefix "(";
> +
> +  # Returns the GVariant value that most closely matches the given Nix
> +  # value. If no GVariant value can be found then `null` is returned.
> +
> +  mkValue = v:

Nice. Please also add it to https://github.com/NixOS/nixpkgs/blob/2ba28b9c95690e40187c99d6756e98ac58d678b2/doc/doc-support/default.nix#L6 so that it is included in the Nixpkgs manual (buildable with `nix-build pkgs/top-level/release.nix -A manual`).
