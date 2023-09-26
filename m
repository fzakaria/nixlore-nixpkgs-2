From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 01:11:20 +0000
Message-ID: <257351.c1734680849@nixpkgs.nixlore.dev>
In-Reply-To: <257351@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#issuecomment-1734680849
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I don't see why `intersect /foo /bar` can't return `{ base = /; tree` = null; }`.

The motivation comes from this example, which should work:

```nix
toSource {
  root = ./foo;
  fileset = intersect ./foo ./.;
}
```

If `intersect ./foo ./.` would use the common prefix (`./.`) as the base path, `toSource` would complain that the base path is outside of the root, when clearly that's not what the user would expect. So the base path of `intersect ./foo ./.` should instead be `./foo`.

Extending that, this should also succeed without an error:
```nix
toSource {
  root = ./foo;
  fileset = intersect ./foo ./bar;
}
```

though this would give an empty result, but that's as one would expect.

(this will definitely have to go into the design document)
