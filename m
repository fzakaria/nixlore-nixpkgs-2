From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Fri, 15 Sep 2023 17:07:40 +0000
Message-ID: <255086.rc1327576815@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1327329898@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1327329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1327576815
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,97 @@ with lib;
> [...]
> +      drvToAttrsFolder = acc: drv: lib.recursiveUpdate acc (drvToAttrs drv);
> +
> +      pkgsToAttrs = lib.foldl' drvToAttrsFolder {};
> +    in
> +    types.coercedTo
> +      (types.listOf types.package)
> +      pkgsToAttrs
> +      (types.coercedTo

I tried this, but the big downside is that we cannot control the names anymore in that case, and so we get a difference in behaviour between `environment.systemPackages = [ pkgs.hello ];` and `environment.systemPackages = { inherit (pkgs) hello; };`.

In the first case we get `"${pkgs.hello.name}"` as attribute name (since not every derivation has a pname), but in the second case we get `"hello"`, and so the way to override this package would depend on how it was originally put into `systemPackages`, which seems unnecessarily brittle.

So we need a name that can be derived from the derivation since in the case of a list we don't have anything else to derive the name from when we convert the list into an attr set. And ideally we would then make sure that the two other ways of defining `systemPackages` use the exact same naming scheme, so that things are stable and predictable.

What do you think?
