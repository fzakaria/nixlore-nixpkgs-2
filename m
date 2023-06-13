From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 01:27:59 +0000
Message-ID: <234615.rc1227409709@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227409709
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

Will want to copy the docs from https://github.com/nix-community/home-manager/blob/b01eb1eb3b579c74e6a4189ef33cc3fa24c40613/docs/writing-modules.adoc so that it can be included in the manual.
