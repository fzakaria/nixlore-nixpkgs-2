From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Wed, 12 Jul 2023 05:26:23 +0000
Message-ID: <236407.c1631870946@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1631870946
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To @tjni :

> From what I have seen, withPackages expects nix packages, so I suggest withCrates as an alternative.

This is somewhat modeled after `python.withPackages`, `octave.withPackages`, etc. I sort of like using the generic term, but don't feel too strongly about it.

> For organization, generating the Cargo.toml and the Cargo.lock could live as separate derivations.

Okay, I've moved `Cargo.toml` to its own derivation in the latest version.

> Generating the Cargo.toml can leverage [writeText](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeText), and concatenating the crates into the dependencies section can maybe leverage lib.strings.concatMapStringsSep to avoid some Bash scripting.

Done!

> To parse the vendored directory, I wonder if we can skip the Python dependency by using [pkgs.fd](https://github.com/sharkdp/fd) and [pkgs.yq-go](https://github.com/mikefarah/yq) to do the heavy lifting.

Good idea, I can take a stab at that. Although, I think Python is an early bootstrapping requirement for Nixpkgs, so it's likely to already be present in the store.
