From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] put all option docs build flavors on equal footing
Date: Mon, 06 Dec 2021 00:53:35 +0000
Message-ID: <147265.rc762644298@nixpkgs.nixlore.dev>
In-Reply-To: <147265.patch.027f7e1b7f45@nixpkgs.nixlore.dev>
References: <147265@nixpkgs.nixlore.dev> <147265.patch.027f7e1b7f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147265#discussion_r762644298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -24,18 +24,25 @@
> [...]
> -    else if builtins.isList x then map substFunction x
> +  # Make a value safe for JSON. Functions are replaced by the string "<function>",
> +  # derivations are replaced with an attrset
> +  # { _type = "derivation"; name = <name of that derivation>; }.
> +  # We need to handle derivations specially because consumers want to know about them,
> +  # but we can't easily use the type,name subset of keys (since type is often used as
> +  # a module option and might cause confusion). Use _type,name instead to the same
> +  # effect, since _type is already used by the option system.

option system → module system?
