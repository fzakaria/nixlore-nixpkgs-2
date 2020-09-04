From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Better type deprecation messages
Date: Fri, 04 Sep 2020 12:11:52 +0000
Message-ID: <97114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97114
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
We want to deprecate option types over time, but how it's currently done, it's very hard to figure out which options actually use these deprecated types. This PR improves on this by allowing types to set a `deprecationMessage`, which when set, is displayed along the option that uses the type.

So with an option using `types.loaOf`, you now get
```
trace: warning: The type `types.loaOf' of option `foo.bar' defined in
  `/home/infinisil/src/nixpkgs/config.nix' is deprecated. Mixing lists with
  attribute values is no longer possible; please use `types.attrsOf` instead. See
  https://github.com/NixOS/nixpkgs/issues/1800 for the motivation.
```

Similar for `types.string` and `types.optionSet`. I also removed `types.list` completely because it's been deprecated for 7 years.

Previous PR's/commits that deprecated option types: https://github.com/NixOS/nixpkgs/commit/fd803fce606a007403ba6d05f09ed2e6a3371830, https://github.com/NixOS/nixpkgs/pull/54637, https://github.com/NixOS/nixpkgs/pull/66346 (https://github.com/NixOS/nixpkgs/issues/16750), https://github.com/NixOS/nixpkgs/pull/96042 (https://github.com/NixOS/nixpkgs/issues/1800, https://github.com/NixOS/nixpkgs/pull/63103, https://github.com/NixOS/nixpkgs/issues/77189)

I also plan to deprecate more types in the future.

Ping @roberth @rycee @Profpatsch @danbst @rnhmjoj @worldofpeace @cole-h 

###### Things done
- [x] Checked that all the deprecated types are usable and display the deprecation message

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97114
base-commit: d3b47f15561ce11f589fdea3ddb8e7839ef825f8
