From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Tue, 31 Jan 2023 18:52:25 +0000
Message-ID: <211855.rc1092350788@nixpkgs.nixlore.dev>
In-Reply-To: <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1092350788
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -412,10 +413,43 @@ rec {
> [...]
> +              m.key
> +
> +            else if isFunction m
> +            then
> +              let mAttrs = m fakeArgs;
> +                  fakeArgs =
> +                    mapAttrs
> +                      (k: v: throw "If a module in 'disabledModules' is not referenced by its path, it must be identified by a 'key' attribute. Retrieving this attribute failed for ${theModule} in the 'disabledModules' of a module in '${file}', because its 'key' attribute requires the module argument '${lib.strings.escapeNixIdentifier k}' to be computed first. This is not possible, because the set of applicable modules must be determined before any configuration can be computed.")

I don't think keys behind functions should be allowed. Flake-aware code can map over `nixosModules.*`, wrapping each using `module: { key = "<flake>#<attr>"; imports = [ module ]; }`. Providing fake arguments won't be necessary like that.

Also by not allowing functions, this change can be seen as just allowing modules to be coerced to a string in a different way using `.key`, similar to `.outPath` and `.__toString`, which sounds more reasonable to me, because evidently from this code here, `disabledModules` and `imports` are fundamentally different (`disabledModules` only needs a reference to a module, while `imports` needs the module itself).

However an alternative idea I'd be more in favor of is to require all `imports` to have a `key`. So you couldn't just do `imports = [ {} ]` anymore, it would have to be `imports = [ { key = "something"; } ]`, the key can't be behind the fixed point though. This then ensures that all modules have a stable reference that can be used to disable them. And it would also allow using all modules in both `imports` and `disabledModules`.
