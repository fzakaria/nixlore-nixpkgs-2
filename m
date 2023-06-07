From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Wed, 07 Jun 2023 11:14:07 +0000
Message-ID: <236407.c1580562358@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1580562358
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Transform crate names into a Cargo.toml referencing them at the latest version.

Not quite the latest version, I set the dependency constraint to `*` for all of them and let Cargo solve. I think this will always lead to the latest versions, subject to the constraints. You could imagine an extension of this allowing you to specify nontrivial constraints.

> Generate an init script that loads those (name, path) pairs.

Right, but at the moment I'm only loading the pairs corresponding to top-level dependencies in the `Cargo.toml`. The idea being that these are the only ones you should be able to call `use` on.

I've just been noticing that `evcxr` may still be hitting the network when you type `use rand` in the example above. I think I need to either a) add the full set of dependencies to the init script, in an appropriate topological order, or b) somehow set the Cargo config so that it uses a local registry and index. I'm slightly confused because the result of `importCargoLock` is similar to but not quite the same as the result of `cargo vendor`. Still trying to figure this out, any help would be appreciated.

Thanks for the feedback! I'll look into incorporating that tomorrow.

> If we add this crates-io index, how do we manage it, considering that it is updated every couple of minutes?

I'm told this sort of thing can be done with a bot called `r-ryantm`...
