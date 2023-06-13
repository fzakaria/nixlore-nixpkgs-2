From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 02:48:14 +0000
Message-ID: <234615.rc1227462968@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227462968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +      (mapAttrsRecursiveCond (value: !lib.gvariant.isGVariant value)
> +        (path: value: true)
> +        (foldl'
> +          (root: name: if hasAttr "${name}" root then root."${name}" else
> +          throw "${concatStringsSep "." (tail path)} doesn't exist in settings.")
> +          { v = settings; }
> +          path)))
> +    { v = locks; }).v;

It is very difficult to see which attributes belong to which function. Could you please indent it so it is clearer, for example:

```suggestion
  recuriseLock =
    settings:
    locks:

    (lib.mapAttrsRecursive
      (path:
      value:

      lib.optionalAttrs
        value
        (lib.mapAttrsRecursiveCond
          (value': !lib.gvariant.isGVariant value')
          (path': value': true)
          (foldl'
            (root: name: root."${name}" or throw "${lib.concatStringsSep "." (lib.tail path)} doesn't exist in settings.")
            { v = settings; }
            path
          )
        )
      )
      { v = locks; }).v;
```

Or consider splitting the function somehow.
