From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkShell` alternative that doesn't include stdenv, for use with `direnv` or impure `nix develop`
Date: Thu, 25 Nov 2021 00:40:28 +0000
Message-ID: <147060.c978597076@nixpkgs.nixlore.dev>
In-Reply-To: <147060@nixpkgs.nixlore.dev>
References: <147060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147060#issuecomment-978597076
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nix shell` to provide a whole set of dependencies at once seems rather awkward. And of course if I need anything else like `PKG_CONFIG_PATH` then this doesn't work (presumably this var is populated via a shell hook).

I actually do have a `cleanStdenv` wrapper I wrote that basically uses a `preHook` to record the initial `PATH` provided by stdenv, then a `shellHook` that removes this from the new resulting `PATH`, but it feels a bit fragile and I'm unsure whether it will work if I explicitly request any of the stdenv packages. I'm also unsure if there's anything else from stdenv that I accidentally inherit from this (I haven't done a detailed inspection of all resulting env vars yet).

Having something in nixpkgs that did this officially would feel a lot more reliable. And this also feels like something that should be generally useful for others.
