From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 16:22:27 +0000
Message-ID: <212282.c1403877671@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#issuecomment-1403877671
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

> Can we add tests / `meta` to the individual packages saying what pkg-config they provide?

A meta attribute should not be part of the derivation.

> Then, as a prelude to generating the global mapping, we can at least assert that it matches what the individual packages say.

So then it should be part of the derivation, or we should generate a `tests` attribute for it.

Doing this kind of automatic stuff isn't really feasible in the current architecture, as hooks can, by nature, not affect the attribute set. If packages were modules, this would have a fantastic ui:

```
imports = [ pkgModules.pkg-config ];
pkg-config.export = [ "nix-expr" "nix-store" ];
```

`pkgModules.pkg-config` can then touch all the attributes it needs to, whether that's the package `meta`, `tests`, or adding an `installCheck` hook in the derivation.

Alternatively, we'd have to add this logic to `mkDerivation` itself, which I feel would make things worse.

Doing it in this PR would blow up the scope. It's already tested, just differently, so I don't think it should be a blocker.
