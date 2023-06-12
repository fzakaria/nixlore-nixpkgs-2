From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 12 Jun 2023 23:37:46 +0000
Message-ID: <234615.rc1227342176@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.fb52d5df8669@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.fb52d5df8669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227342176
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,6 +175,41 @@ rec {
> [...]
> +
> +     Example:
> +       flattenAttrsCond
> +         # never stop recursing
> +         (as: true)
> +         (path: value: [ {name = lib.concatStringsSep "." (lib.reverseList path) } ] )
> +         { a.b = 1; c.d = 2; }
> +         => { "a.b" = 1; "c.d" = 2; }

It actually returns `{ name = "c"; }`, so the function does not return list of name value pairs.
