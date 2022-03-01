From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disallow declaring options named `config` and `options` (and others)
Date: Tue, 01 Mar 2022 17:27:26 +0000
Message-ID: <162398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162398
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Options being allowed to be named `config` and `options` causes problems related to module syntax. The canonical module syntax has a number of _sections_, mainly `config`, `options`, `imports`, `disabledModules` and `freeformType`, which are the only allowed top-level attributes. This might look like
```nix
{
  imports = [ ... ];
  options = ...;
  config = ...;

  # Not allowed
  foo = ...;
}
```
But another syntax, sometimes called shorthand syntax, is also supported, which triggers when neither `options` nor `config` is set. In this alternate syntax, setting arbitrary attributes is valid, with the semantics that they get put into the `config` section. This might look like this:
```nix
{
  imports = [ ... ];
  # options, config <- needs to not be defined
  
  foo = ...;
}
```
This is then equivalent to
```nix
{
  imports = [ ... ];
  config.foo = ...;
}
```
If you don't need any option definitions, this syntax is more convenient.

---

The problem arises when you have options with names matching the section names, such as `config`, `options`, `imports`, or others. Assuming we have an option named `options`, then we can't use the convenient shorthand syntax:
```nix
{
  # Since `options` is declared, the canonical syntax is used, not the shorthand one,
  # making this be an option declaration, not a definition!
  options = ...;
}
```
To actually declare this option you need to use
```nix
{
  config.options = ...;
}
```Similarly, if you have an option named `config`, you can't do
```nix
{
  config = ...;
}
```
but instead need to write
```nix
{
  config.config = ...;
}
```
If options have a name matching another section name, like `imports` or `disallowedModules`, shorthand syntax also can't be used, because these attributes are interpreted as sections, not options definitions. E.g. with an option named `imports`, the following doesn't work:
```nix
{
  imports = ...;
}
```
Instead this is needed:
```nix
{
  config.imports = ...;
}
```
---

These same problems are also caused by submodules, except that there it's even more nuanced, because submodules declared with `types.submodule` historically have always forced the shorthand syntax by wrapping its definitions into a `config` value. This was done to prevent surprises when trying to set a `config` option. E.g. if you have an option `foo` of type `types.submodule`, which itself has a nested `config` option, then you can do this:
```nix
{
  foo.config = ...;
}
```
Instead of having to do this:
```nix
{
  foo.config.config = ...;
}
```
But the flip side is that there's no way to then declare non-`config` sections. The only known hack around this is to declare values as a function, because only attribute values are wrapped under `config` (since anything else wouldn't be valid as av config value):
```nix
{
  foo = { ... }: {
    options = ...;
  };
}
```
With the introduction of `types.submoduleWith`, a parameter `shorthandOnlyDefinesConfig` was introduced, which controls whether this `config` wrapping is done, defaulting to it not being done (in contrast with `types.submodule`)

## Suggested solution

By disallowing options to be named according to a section name, we can always know whether an attribute is a section or an option name, allowing us to avoid all these problems:
- No more weird edge cases regarding shorthand syntax: Every option can be defined using shorthand syntax.
- The whole `config` wrapping for `types.submodule` and `types.submoduleWith` can be removed, cleaning up code and removing the need for function hacks.
- We should also change the rule of "`options` or `config` being set implies canonical syntax" to just "`config` being set implies canonical syntax". If options can't be named `options`, then there's no reason options couldn't be declared using an `options` attribute while using shorthand syntax for `config`.

The hardest part is backwards compatibility and transition, because in NixOS there are a whole bunch of options named `config` and some named `options` (and one named `imports`). Another section name that could be problematic is `key`.

We should also consider whether it's possible to rename `config` and `options` to something else. I've heard complaints in the past that these have been confusing.

Ping @roberth @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162398
