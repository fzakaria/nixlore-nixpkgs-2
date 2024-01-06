From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 06 Jan 2024 10:46:06 +0000
Message-ID: <234651.rc1443689141@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1443689141
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> [...]
> +    ;
> +})
> +```
> +:::
> +
> +Should there be a need to modify the result derivation, `lib.customisation.extendMkDerivationModified` additionally takes a derivation modification function as the first argument. See the definition of `buildPythonModule`/`buildPythonApplication` in `pkgs/development/interpreters/python/mk-python-derivation.nix` for practical use cases.
> +
> +Extending a build helper with `lib.extendMkDerivation` is different from extending the fixed-point arguments with `lib.extend` or [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs), as the implementation can choose *not* to pass some input arguments (e.g. `impassablePredicate`) down the base build helper instead of having to pass everything like a conventional [override](#chap-overrides).

`lib.extend` (and `overrideAttrs`) also don't have convenient ways to use `recursiveUpdate` (instead we end up doing things like `passthru = drv.passthru // { foo = "bar"; };`) etc.

```suggestion
`lib.extendMkDerivation helper defaults` is usually preferable to `args: helper (lib.extend defaults (_: args))` or `(helper defaults).overrideAttrs`, as `extendMkDerivation`
- is more flexible: `defaults` can depend on the arguments and control how they are included: discarding some fields, using `lib.recursiveUpdate`, etc.
- produces a build helper which itself accepts both plain attrsets and fixed-point ones;
- preseves the original helper's argument metadata, see [`lib.functionArgs`](#function-library-lib.trivial.functionArgs).
```
