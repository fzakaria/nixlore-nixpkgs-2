From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] toShell*: turn nix data-structures into its shell equivalents
Date: Sat, 27 Nov 2021 08:26:13 +0000
Message-ID: <147551.c980524203@nixpkgs.nixlore.dev>
In-Reply-To: <147551@nixpkgs.nixlore.dev>
References: <147551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147551#issuecomment-980524203
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one could just as easily write `myMapCode = toShellMap testData`
> I don’t see the advantage of wrapping this in a file.

env vars length, CLI arguments count, and others, have hard limits

![image](https://user-images.githubusercontent.com/47480384/143673553-acdd7d40-8cff-4630-9ddd-15aaa0dcdd0d.png)

example
```nix
let
  testData = genAttrs (map toString (range 1 10000)) (name: "value");
in
nixpkgs.stdenv.mkDerivation {
  name = "example";
  builder = ./builder.sh;
  someVarSetup = toShellMap testData;
}
```
this is why files (example: [passAsFile](https://nixos.org/manual/nix/stable/expressions/advanced-attributes.html#advanced-attributes)) come into play, they allow people to overcome those limits by encapsulading lots of data into small identifiers

now, this do happen in real life, for example:
- https://github.com/fluidattacks/makes/issues/746

`toShellMapFile` is not bound to these limits

anyway, if people prefer and their maps are small, they can use `toShellMap` :)

> I don’t see the advantage of wrapping this in a file.

For big maps or people who do not like using `eval`, `toShellMapFile` is the way to go
