From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: fix type error for haskellPackages
Date: Mon, 01 Feb 2021 14:02:36 +0000
Message-ID: <111534.rc567847211@nixpkgs.nixlore.dev>
In-Reply-To: <111534.patch.07e947ce00b0@nixpkgs.nixlore.dev>
References: <111534@nixpkgs.nixlore.dev> <111534.patch.07e947ce00b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111534#discussion_r567847211
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -43,7 +43,7 @@ in {
>        haskellPackages = mkOption {
>          default = pkgs.haskellPackages;
>          defaultText = "pkgs.haskellPackages";
> -        type = types.package;
> +        type = types.functionTo (types.listOf types.package);

It isn't a function.

I don't think we can do better than this without compromising performance.

```suggestion
        # unspecified: Avoid the cost of evaluating _every package_ in the `haskellPackages` attrset.
        type = types.attrsOf types.unspecified;
```

This is lazy enough, because:

```
nix-repl> (lib.types.attrsOf lib.types.unspecified).check { a = builtins.throw "too strict"; } 
true
```

I suppose we could set a `_type = "haskellPackages";` attribute in those package sets so we can catch the mistake without the cost, but let's fix this first.
