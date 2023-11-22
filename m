From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitmsgfmt: init at 1.6.0
Date: Wed, 22 Nov 2023 00:57:04 +0000
Message-ID: <249865.r1743387821@nixpkgs.nixlore.dev>
In-Reply-To: <249865@nixpkgs.nixlore.dev>
References: <249865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249865#pullrequestreview-1743387821
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

# Reviewed points

Result of `nixpkgs-review pr 249865` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- commitmsgfmt

- [ ] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [ ] `cargoHash256` is used for traditional Nix `SHA-256` hashes

# Possible improvements

1. package path:
	- Packages should go on [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/blob/cf9a7cd48adb81814dd5d92747a06b4854e5f908/pkgs/by-name/README.md?plain=1#L1). In this case, it would be `pkgs/by-name/co/commitmsgfmt/package.nix`.
	- By moving the `default.nix` file to the mentioned `package.nix` location,
	  there's no need to alter `pkgs/top-level/all-packages.nix`.
1. `cargoHash`: As it is stated on the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo):
	> `buildRustPackage` requires either the `cargoSha256` or the `cargoHash`
	> attribute which is computed over all crate sources of this package.
	> `cargoHash256` is used for traditional Nix SHA-256 hashes, such as the one
	> in the example above. `cargoHash` should instead be used for SRI hashes.

# Comments

1. `meta.platforms` is set by `rustPlatform.buildRustPackage`, so it is set, even though the attribute `meta.platforms` is not present.
