From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Mon, 31 May 2021 16:05:16 +0000
Message-ID: <124961.c851577874@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851577874
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> by copying `Cargo.lock` from source trees into a combined file, in this case `sources.nix`. IFD is no longer required, automated bumps work as intended, and there is only one generated/copied file to track.

I am not sure I like the idea of having big blobs of TOML in Nix strings. Separation of concerns and all that.

Couldn't you store the lockfiles separately (e.g. `broot.lock` for a source with the attribute `broot`) and import that?

I realize that this is currently not usable with `buildRustPackage`, because it expects a `cargoLock` attribute and passes that to `importCargoLock`. But it may not be too late to consider changing that.
