From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sat, 08 May 2021 09:43:57 +0000
Message-ID: <122158.c835250850@nixpkgs.nixlore.dev>
In-Reply-To: <122158@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#issuecomment-835250850
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we merge this in we need at least one test that checks that the feature isn't broken. Any small packaging test might do as long as it makes use of outputHash and whatever else we might end up with.

Added three tests:

* A Rust crate with a crates.io dependency
* A Rust crate with a git dependency with no rev specified in `Cargo.toml`.
* A Rust crate with a git dependency with a rev specified in `Cargo.toml`.

I used `rand` as the dependency, since it it is part of a Cargo workspace and uses dependencies from the same workspace.

To avoid that a user has to specify the hashes for all the dependencies from a workspace crate, I changed `importCargoLock` such that when a user specifies:

```nix
outputHash = {
  "rand-0.8.3" = "sha256-CnMJWpSnU6slmCJhbxaXq0ikxVZDk4SQwmFYNlSEQnk=";
};
```
`rand-0.8.3` is mapped to its git commit SHA for `rand-0.8.3` from the lockfile. Each git dependency that uses the same git commit SHA will then use the same output hash. I think this is more ergonomic than asking the user to use something like

```nix
outputHash = {
  "f0e01ee0a7257753cc51b291f62666f4765923ef" = "sha256-CnMJWpSnU6slmCJhbxaXq0ikxVZDk4SQwmFYNlSEQnk=";
};
```
