From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Wed, 07 Jun 2023 10:37:24 +0000
Message-ID: <236407.c1580475559@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1580475559
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed really cool.

If I understand correctly, your approach is:

1. Transform crate names into a Cargo.toml referencing them at the latest version.
2. Fetch the crates.io index and use that to generate a Cargo.lock.
3. Vendor the dependencies.
4. Crawl the vendored directory to get (crate name, vendored crate path) pairs.
5. Generate an init script that loads those (name, path) pairs.

Here are some (personal) opinions:

1. From what I have seen, `withPackages` expects nix packages, so I suggest `withCrates` as an alternative.
2. For organization, generating the Cargo.toml and the Cargo.lock could live as separate derivations.
3. Generating the Cargo.toml can leverage [`writeText`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeText), and concatenating the crates into the dependencies section can maybe leverage `lib.strings.concatMapStringsSep` to avoid some Bash scripting.
4. To parse the vendored directory, I wonder if we can skip the Python dependency by using [`pkgs.fd`](https://github.com/sharkdp/fd) and [`pkgs.yq-go`](https://github.com/mikefarah/yq) to do the heavy lifting.

And a question posed to everyone:

If we add this crates-io index, how do we manage it, considering that it is updated every couple of minutes?
