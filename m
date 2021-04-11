From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite types in module descriptions.
Date: Sun, 11 Apr 2021 18:23:11 +0000
Message-ID: <119178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119178
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A cool feature of the NixOS module system is that module descriptions are typed and in some way self descriptive.
This is the basis for [https://search.nixos.org/options](https://search.nixos.org/options).
Structured/typed module configurations may also support new GUI or web based tools for editing and analyzing NixOS configurations.
Types are built with `lib/types.nix` and 99.9% of all types that are used in NixOS are inductive (lists etc are hard coded).

I found only three exceptions in the code base.
The exceptions are when modules define a Nix version of `JSON`, `YAML` or `TOML`.
An example is `nixos/modules/services/web-servers/traefik.nix`:

```
jsonValue = with types;
    let
      valueType = nullOr (oneOf [
        bool
        int
        float
        str
        (lazyAttrsOf valueType)
        (listOf valueType)
      ]) // {
        description = "JSON value";
        emptyValue.value = { };
      };
    in valueType;
```
Nix itself can handle these definitions fine,
but they complicate tool support for NixOS configurations.
I think this kind of definitions have a bad cost to benefits ratio.

I would propose the the following:
* Only allow inductive types (per documentation).
* If possible add some test for that in `lib/types.nix`.
* Add JSON as a hard coded type in `lib/types.nix`.
* If absolutely necessary, then there should be a flag in the type description,
that tools can check to avoid running into an infinite recursion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119178
