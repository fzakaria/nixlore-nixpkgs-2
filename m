From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sat, 12 Aug 2023 07:02:30 +0000
Message-ID: <234615.c1675750964@nixpkgs.nixlore.dev>
In-Reply-To: <234615@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#issuecomment-1675750964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also reading [discourse.nixos.org/t/write-key-value-using-lib-hm-gvariant-for-home-manager/31234](https://discourse.nixos.org/t/write-key-value-using-lib-hm-gvariant-for-home-manager/31234), I realized we might eventually want mkValue to turn Nix attrsets into GVariant dictionaries with string keys. If we allow nested keys, it would not be possible.
> 
> I thought we need to convert the attrs to a GVariant dictionaries first anyway.

Right but we might still implement it with something like the following:

```patch
@@ -68,6 +69,11 @@ rec {
       else mkArray v
     else if isGVariant v then
       v
+    else if builtins.isAttrs v then
+      lib.throwIf
+        (v == {})
+        "Please create an empty dictionary with something like `lib.gvariant.mkEmptyArray (lib.gvariant.type.dictionaryEntryOf lib.gvariant.type.string lib.gvariant.type.int32)`"
+        (lib.mapAttrsToList mkDictionaryEntry v)
     else
       throw "The GVariant type of ${v} can't be inferred.";
 
```

But I have not considered all the downsides yet so it is probably best left for future PRs as well.

---

> > Yes, NixOS modules use nested attribute sets for their options but dconf is not NixOS. When modelling a domain, we should stick as closely as possible to it.
> 
> But I thought the whole point of `toINI` is expressing ini files with native nix stype attrs. It's reasonable to me to convert the dconf path as a nested attrs.

The use of `toINI` is implementation detail IMO – the point is modelling dconf database contents in Nix. With that in mind, I think automatically converting leaf values makes sense for convenience, just like we do with [RFC 42 settings](https://github.com/NixOS/rfcs/pull/42) . But I am still not convinced replicating the hierarchy is needed.

In INI-based settings, you often have two levels: sections and keys. dconf appears hierarchical but in practice, people tend to think in two levels as well: GSettings schemas (analogous to INI sections, as they are used as such in keyfiles) and keys. This is also evidenced in the way you write the examples:

```nix
test.not.locked = mkInt32 1;
test.is.locked = "locked";
```

not

```nix
test = {
  not.locked = mkInt32 1;
  is.locked = "locked";
};
```

(Though I admit nesting would feel natural in some use cases, e.g. with relocatable schemas. But those are comparatively rare so I am still not convinced the added possibilities for silent misconfiguration is worth it.)

(Actually, dconf describes itself as a key database, which is also shown in commands `dconf read /org/gnome/desktop/wm/keybindings/move-to-center` and lockfiles. So maybe we should go even further and have the settings be single level, and leave the nesting for future GSettings schema-based higher-level module.)

See also the `environment.etc` NixOS option for another instance of this pattern.

I am not saying I will never be convinced the other way but for now I think the paths as strings close fewer doors. It can always be extended with nesting-attributes paths support or `mkValue` for dictionaries later, while the other way is not possible.
