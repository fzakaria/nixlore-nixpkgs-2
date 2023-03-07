From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Tue, 07 Mar 2023 14:32:44 +0000
Message-ID: <206179.rc1127957822@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055710901@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055710901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1127957822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -131,8 +141,20 @@ rec {
> [...]
> +        filterSections = keepAttrs: lib.filterAttrs (_: val: lib.isAttrs val == keepAttrs) transformedValue;
> +
> +        genArgs = (removeAttrs args ["globalSection" "listToValue"]);
> +      in
> +        if globalSection then
> +          lib.generators.toINIWithGlobalSection genArgs {
> +            globalSection = filterSections false;
> +            sections = filterSections true;

Hmm it's an interesting idea, but I think we can make it work without pushing the edge case responsibility to all the modules. To do this we just need to detect whether there's a `global` keyword, and if so, request the user to distinguish between global sections and normal ones. More formally:
- Each definition of a `types.ini` option can either be of type `attrsOf (attrsOf iniAtom)` or `{ globalSection :: attrsOf iniAtom, sections :: attrsOf (attrsOf iniAtom) }`. In case of ambiguity, an appropriate error is thrown. Additionally if the type would be unambiguously the former one, but `globalSection` is a section name, an appropriate error is thrown. Internally the former gets coerced to the latter.

Here's some examples:
```nix
{
  settings = lib.mkMerge [
    # Valid, unambiguously the former type
    {
      foo.bar = 10;
      bar.baz = 20;
    }
    # Valid, unambiguously the latter type
    {
      globalSection.foo = 10;
      sections.bar.baz = 20;
    }
    # Invalid, ambiguous type
    {
      globalSection.foo = 20;
    }
    # Valid, only a global section, arguably the main drawback
    {
      globalSection.foo = 20;
      sections = {};
    }
  ];
}
```
