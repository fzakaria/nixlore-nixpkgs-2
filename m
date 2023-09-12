From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Tue, 12 Sep 2023 17:22:07 +0000
Message-ID: <254790.c1716136275@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1716136275
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus I see thanks, so you have definitions like these:

```nix
{
  disk.foo = {
    type = "disk";
    content = { ... };
  };
  disk.bar = {
    type = "zpool";
    content = { ... };
  };
}
```

where depending on the `type` option (this should really be renamed, "tag"?), the option type of `content` changes.

---

Here's an alternate proposal that would be fairly idiomatic in the current module system and work with the current documentation rendering by default:

```nix
{
  disk = { ... };
  zpool = { ... };
}
```

where the attribute name determines the type/tag. This could use some new type to support that, e.g.
```
lib.types.tagged {
  disk.options = { ... };
  zpool.options = { ... };
}
```

This type would then essentially be implemented as `attrsOf (submodule ...)`, but with an additional check that only one attribute can be set.
