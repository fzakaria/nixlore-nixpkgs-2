From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Tue, 01 Jun 2021 05:56:27 +0000
Message-ID: <124961.c851839409@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851839409
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so we will have to cpoy `Cargo.lock` to somewhere relative to `sources.nix` during running `nvfetcher`. This could be a workaround, but imagine that you have tons of Rust packages like that to be handled by `nvfetcher`, if we make a copy of each lock file, scattering generated files would be too annoying, i.e. we want to maintain only the `sources.nix`, the monolithic file which contains all we need to create drvs for a set of packages.

Thanks for the detailed description of your use case. I think the proposed change would be nicer if it would allow passing in the Cargo lock file as a Nix attrset rather than a TOML string. This would offer a more flexible interface and provide well-formedness guarantees. I am not sure if we could make this work easily:

* `nvfetcher` would have to convert the lock file to Nix.
* Nix currently doesn't have a `toTOML` built-in. So, we'd have to use `builtins.toJSON` plus something like `json2toml` from `remarshal` to generate the lock file in the vendor directory. I am not sure if this roundtrip is lossless.
