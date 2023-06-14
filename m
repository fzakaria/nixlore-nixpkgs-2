From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Wed, 14 Jun 2023 16:41:40 +0000
Message-ID: <234615.rc1229902673@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1229698871@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1229698871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1229902673
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,6 +175,41 @@ rec {
> [...]
> +         (path: value: [ { "${lib.concatStringsSep "." path}" = value; } ] )
> +         { a.b = 1; c.d = 2; }
> +         => { "a.b" = 1; "c.d" = 2; }
> +
> +     Type:
> +       flattenAttrsCond :: (AttrSet -> Bool) -> ([String] -> a -> AttrSet) -> AttrSet -> AttrSet
> +  */
> +  flattenAttrsCond =

I put it into let-in.
