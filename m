From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 13:27:00 +0000
Message-ID: <255086.rc1325951776@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325911315@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325911315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1325951776
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -6,6 +6,34 @@
> [...]
> +  packagesByPrio = types.coercedTo
> +    (types.listOf types.packageByPrio)
> +    pkgsToAttrs
> +    (types.attrsOf (types.submodule ( { lib, ... }: {
> +      options = {
> +        enable = lib.mkEnableOption "the package";
> +        package = lib.mkOption {
> +          type = types.packageByPrio;

That looks nice indeed.

But we'd need two levels of coercions then, something like
```
type = coercedTo (listOf packages) (...) (
  coercedTo (attrsOf package) (...) (submodule {
    options = {
      enable = mkEnableOption "...";
      package = mkOption { ... };
      outputs = mkOption {
        type = attrsOf bool;
      };
    };
  })
);
```

I'd need to experiment a bit with that to see how well it works.
