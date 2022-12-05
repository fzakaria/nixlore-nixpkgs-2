From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo test` and `buildRustCrate` disagree on test module names
Date: Mon, 05 Dec 2022 07:21:32 +0000
Message-ID: <204051.c1336854636@nixpkgs.nixlore.dev>
In-Reply-To: <204051@nixpkgs.nixlore.dev>
References: <204051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204051#issuecomment-1336854636
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason you're using `buildRustCrate` over `buildRustPackage`?

We're using [`crate2nix`](https://github.com/kolloch/crate2nix). AFAIU `buildRustPackage` just builds 1 thing in isolation with help of `cargo`, without caching of dependencies and so on: only really useful to build a binary or something. We're instead developing Rust software with large dependency tree and such.
