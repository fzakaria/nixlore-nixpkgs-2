From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 25 Feb 2023 02:35:23 +0000
Message-ID: <206179.rc1117851829@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055710901@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055710901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1117851829
X-GitHub-Login: ThinkChaos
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

Put this on the back-burner for a while, and looking into it again now.

> Either we add this splitting idea to lib.generators and pkgs.formats or neither. Now having the interface for lib.generators.toINIWithGlobalSection already decided, it makes most sense to just use the same interface for pkgs.formats too.

I agree with this, but I'd prefer to make backwards compatible changes to the ini formats and generators so `formats.ini` can support splitting.  
Of course `ini` wouldn't support the conflicting global and section names edge case, but the key would be to make switching a module's format from `ini` to (a not yet created) `iniWithGlobalSection` transparent for the user's `settings`.

What I'm thinking is slightly changing  `toINIWithGlobalSection`'s semantics by changing the params  
from `{ globalSection, sections }` to `{ extraGlobals, values }`.  
`extraGlobals` would only accept global values (`attrsOf iniAtom`), as `globalSection` does, but its intended use would mainly be for values whose names conflict with a section.
`values` would be loosened compared to `sections` to accept both global values and sections (`either iniAtom (attrsOf iniAtom)`), and internally split into globals and sections.
Pseudo code to express the relationship between old and new params:  
- `globalSection = extractGlobals values // extraGlobals`
- `sections = extractSections values`

We'd have an assert to ensure `intersectAttrs (extractGlobals values) extraGlobals == { }`, so that nothing gets accidentally shadowed during the attrset merge.

This would make it possible to define `ini` as `iniWithGlobalSection` with `extraGlobals = { }`. Providing an upgrade path for any module that would someday need to support _the edge case_: switch the format from `ini` to `iniWithGlobalSection` and expose a second free-form attrset in the options that would feed be used as `extraGlobals`.  
Maybe something like so (this is just an example, and I'm not proposing a design for the module API):
```nix
{
  settings = { conflictingName = { ... }; };
  settingsExtraGlobals = { conflictingName = 0; };
}
```

How does that sound?
