From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] Misc static improvements (mainly ocaml and a regression linked to b0b5ef7286dca098f40f5075175105c3c0dfbe05)
Date: Tue, 17 Aug 2021 00:06:37 +0000
Message-ID: <133008.c899896268@nixpkgs.nixlore.dev>
In-Reply-To: <133008@nixpkgs.nixlore.dev>
References: <133008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133008#issuecomment-899896268
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh it might have to be `mkDerivationFromStdenv` so you can tie that knot properly late too. I would also make `make-derivation.nix` just return the function not `{ mkDerivation = ...; }` while you are at it, so that file ends up looking like:

```
{ lib, config }:

stdenv:

/* mkDerivation lambda */
```

The override would be

```stdenv
stdenv.override (old: {
  mkDerivationFromStdenv = ... old.mkDerivationFromStdenv ...;
})
```

and default arg
```
{
...
, mkDerivationFromStdenv ? import ./make-derivation.nix { inherit lib config; }
}: 
...
```
