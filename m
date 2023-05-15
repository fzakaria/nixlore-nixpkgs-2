From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Mon, 15 May 2023 09:13:03 +0000
Message-ID: <228018.rc1193558351@nixpkgs.nixlore.dev>
In-Reply-To: <228018.rc1193554802@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.rc1193554802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1193558351
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -119,7 +119,14 @@ rec {
> [...]
> +          # The following per-cpu defaults `target` ensure that the
> +          # image is stripped, which is now necessary in order to
> +          # avoid circular dependencies.
> +          linux-kernel = lib.optionalAttrs final.isMips {
> +            target = "vmlinux.bin";
> +          } // lib.optionalAttrs final.isPower {
> +            target = "vmlinux.strip.gz";
> +          } // (args.linux-kernel or {});

It's in the commit message (copied below).  The upshot is that `platforms.nix` and `examples.nix` don't have "least upper bounds" -- there may be an assortment of `lib.systems.examples` entries which use CPU XYZ, but there isn't always (or even usually) some root `lib.systems.examples.xyz` which all of them extend from.

```
These defaults are placed within `lib.systems.default` rather than
`lib.systems.examples` since there isn't always a clear inheritance
hierarchy in the latter, let alone a "least upper bound of all
machines with CPU X".  The only other possible place where this
default could be placed would be in `pkgs/os-specific/linux/kernel`,
but at the moment that file isn't structured in a way that makes it
easy to achieve all three of the following goals:

1. Set a default value based on CPU type
2. Ensure that the default will be overridden by more-specific
   choices in `lib/systems/examples.nix`
3. Make it unlikely that refactorings of
   `pkgs/os-specific/linux/kernel` will accidentally lose the
   defaults.
```
