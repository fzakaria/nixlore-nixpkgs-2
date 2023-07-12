From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Wed, 12 Jul 2023 05:09:41 +0000
Message-ID: <236407.c1631859327@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1631859327
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is working well now with no network calls, thanks to the kind help of @davidlattimore.

Let me respond a bit to the overall feedback:

> you'll need frequent updates from the crates.io index

Just because crates.io has a lot of activity doesn't mean that frequent updates are needed for this to be useful. Every package ecosystem has bleeding-edge work going on, but also a core subset of popular and stable packages. (Users who want bleeding-edge snapshots are free to override, of course.)

For example, imagine using this for Rust scripts with a `nix-shell` shebang. Other solutions exist [here](https://nixos.wiki/wiki/Nix-shell_shebang#With_dependencies), but this would be the first method that a) accepts top-level expressions like `println!`, and b) is fully reproducible and Nix-ified, i.e. doesn't rely on Cargo downloading registries and putting stuff in your `~/.cargo` folder.

  Proposed evcxr shebang example
```rust
#! /usr/bin/env nix-shell
#! nix-shell -i 'evcxr.withPackages ["rand"]'

use rand::prelude::*;
let x: u8 = random();

println!("I'm a Rust script! {}", x)
```
> you're performing IFD here which means that the first steps happen single-threaded in the evaluator.

That is true, but in this case the performance penalty hasn't been noticeable for me. We wouldn't expect it to affect Hydra builds as we aren't providing any top-level packages based on this. And, there has been some recent work on a [RFC 92 PR](https://github.com/NixOS/nix/pull/4628), so these perf issues may not exist forever.
