From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Thu, 03 Aug 2023 15:09:03 +0000
Message-ID: <246386.c1664164847@nixpkgs.nixlore.dev>
In-Reply-To: <246386@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#issuecomment-1664164847
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One concern I have with this is that we will no longer have something equivalent to `nix run`.

As an alternative, we can do something like this:
- Have a way to explicitly disable `mainProgram` for packages that do not have a main program, something like `mainProgram = null` which should throw a meaningful error message when used with `lib.getExe` or `nix run`
- Make ofborg check that `"${lib.getBin pkg}/bin/${pkg.meta.mainProgram or (lib.getName pkg)}"` is executable
	- the check should be skipped when `mainProgram` is explicitly disabled 
	- maybe this can be implemented as a default `passthru.tests` in `stdenv.mkDerivation`
- The same check can be added to NixOS options that accept a package, so things fail at build time instead of runtime

This makes sure that (at least for new packages) `lib.getExe` always works, while not requiring any treewide setting of `meta.mainProgram`
