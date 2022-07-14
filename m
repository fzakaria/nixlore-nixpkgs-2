From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An infinite recursion in `nix.settings`
Date: Thu, 14 Jul 2022 08:02:11 +0000
Message-ID: <181427.c1184127184@nixpkgs.nixlore.dev>
In-Reply-To: <181427@nixpkgs.nixlore.dev>
References: <181427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181427#issuecomment-1184127184
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that `nix.settings` has a `freeformType` based on `attrsOf`, which supports `mkIf`. Because of `mkIf` support, it behaves like

```nix
let
  settings = filterAttrs
    (k: v: isNotMkIfFalse v)
    (yourSettings settings);

  yourSettings = settings: {
    min-free = f settings.max-jobs;
  };

in settings
```

Crucially, `filterAttrs` can only return an attrset after evaluating all the actual values `v`.

Presumably one way to fix this is to change the `freeformType` to use `lazyAttrsOf`. Another way is to add all the known nix settings with their defaults as proper module system options. This way, we're not relying on the `freeformType`. This seems to work, as I can set `nix.settings.max-jobs = config.nix.settings.cores;` without infinite recursion.

Removing `mkIf` support from `nix.settings` seems like too much of a breaking change. Instead, adding more options to `nix.settings` does not break anything and improves the ux.

cc @infinisil did we document this behavior and a solution?
