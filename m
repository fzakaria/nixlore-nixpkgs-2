From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 14 Sep 2020 22:13:32 +0000
Message-ID: <97392.rc488255738@nixpkgs.nixlore.dev>
In-Reply-To: <97392.rc488102646@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev> <97392.rc488102646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#discussion_r488255738
X-GitHub-Login: infinisil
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

I'm not sure if it's possible to implement `toposort` more efficiently. However I can look into whether it's possible to implement a different interface more efficiently, e.g. something that isn't based on a `before` function but on a successor mapping instead, e.g. `graphToposort { foo = [ "bar" ]; bar = []; }` representing `foo` having a directed edge to `bar`. In theory, topo sorts can be `O(|N| + |E|)`, though that might not be implementable in Nix.
