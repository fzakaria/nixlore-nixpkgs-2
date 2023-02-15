From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Wed, 15 Feb 2023 12:20:02 +0000
Message-ID: <215482.c1431283377@nixpkgs.nixlore.dev>
In-Reply-To: <215482@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#issuecomment-1431283377
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use what's more readable/understandable.

I guess it is what we did:

```
allK3s = lib.filterAttrs (n: _: lib.strings.hasPrefix "k3s_" n) pkgs;
```

VS

```
 allK3s =
    let k3sDir = builtins.readDir ../../../pkgs/applications/networking/cluster/k3s; in
    lib.attrsets.mapAttrs' (name: _value: {
      name = "k3s_${name}";
      value = lib.attrsets.getAttrFromPath [ "k3s_${name}" ] pkgs;
    }) k3sDir;
```
