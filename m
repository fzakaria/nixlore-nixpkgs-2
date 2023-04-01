From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Sat, 01 Apr 2023 16:16:17 +0000
Message-ID: <222155.c1493036209@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#issuecomment-1493036209
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have gone ahead and bypassed `impure.nix`.

:+1: 

> There seems to be a bug with optional arguments in functions that are passed through a module option.

Optionality in module arguments themselves is a bit weird and unsupported, but if the value of module argument is a function, you should just get that function and no special behavior. In other words, if you have

```nix
{ hi, ... }:
{ config._module.args = f; }
```

Then `hi` should be identical to `f`.

> This introduces the `nixpkgs.mkPkgsFromArgs` which does not support the legacy `system` argument, but by default will use `builtins.currentSystem`, which I don't know the behaviour of and/or plans for. Thanks in advance. This module is being used by [clojix](https://github.com/sajban/clojix).

If it relies on `builtins.currentSystem` it won't work in pure mode, which really should be supported.
