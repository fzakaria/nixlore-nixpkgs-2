From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Sun, 30 May 2021 15:49:31 +0000
Message-ID: <124961.c851020408@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851020408
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `importCargoLock` as it is now has a major limitation: due to IFD being disabled in hydra, we have to maintain a copy of `Cargo.lock` for every packaged crate within nixpkgs, which is not easy. However like what we've done with `hackage-packages.nix`, we may automatically generate a combined nix expression of `Cargo.lock` in its text form from all the rust crates packaged into something like `crates-packages.nix`. To accomplish that, we may extend the params of `importCargoLock` to accept a string instead of a path.

Are you proposing to create the super-set of all our dependencies as a single Cargo.lock file? Why would that be required to be passed as text while we can do a `builtins.readFile` (for files within nixpkgs)?

If such tooling, that you mentioned, already exists: Can you share an example use case?


> But unlike a short hash, there's no good way of inserting a `derivation` into generated nix expressions to be tracked by version controls. Meanwhile the language specific locks themselves are easier to tackle with, which motivates this pull request.

What do you mean by injection a derivation into the generated nix expressions? Do you want to declare additional dependencies outside of the Cargo.lock file?
