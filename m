From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rblake3sum: init at 0.4.0
Date: Tue, 05 Dec 2023 15:07:37 +0000
Message-ID: <259337.c1840980798@nixpkgs.nixlore.dev>
In-Reply-To: <259337@nixpkgs.nixlore.dev>
References: <259337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259337#issuecomment-1840980798
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 259337` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rblake3sum

- [X] package path fits guidelines
	- It's not on `pkgs/by-name` because it's called with an alternate
	`callPackage`, because of `darwin` --- see [Category Hierarchy](https://github.com/NixOS/nixpkgs/tree/master/pkgs#category-hierarchyhttps://github.com/NixOS/nixpkgs/tree/master/pkgs#category-hierarchy)
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
	- `rustPlatforms.buildRustPackages` already [sets it](https://github.com/NixOS/nixpkgs/blob/ad838e0bf01c09aaced055d15d7e0ea6f5515440/pkgs/build-support/rust/build-rust-package/default.nix#L154)
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [X] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [X] patches that are remotely available are fetched rather than vendored

# Possible improvements

1. The package seems to have only one binary, `rblake3sum`; it could be set as
   `meta`'s `mainProgram`.
