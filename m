From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 14 Sep 2020 17:26:40 +0000
Message-ID: <97392.rc488102646@nixpkgs.nixlore.dev>
In-Reply-To: <97392.patch.444b78fed474@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev> <97392.patch.444b78fed474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#discussion_r488102646
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -302,6 +302,35 @@ rec {
> [...]
> +      name = "orderOf";
> +      description = "ordered entries of ${elemType.description}s";
> +      check = elemType.check;
> +      merge = loc: defs:
> +        let
> +          nodeAttributes = (attrsOf elemType).merge loc defs;
> +          entries = mapAttrsToList nameValuePair nodeAttributes;
> +          sortedEntries = toposort before entries;

`toposort` is `O(n^2)`, so I’m kinda afraid this might slow down the module system even more if it’s used in a few places.
