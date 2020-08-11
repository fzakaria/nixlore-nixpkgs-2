From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Tue, 11 Aug 2020 06:14:19 +0000
Message-ID: <89563.c671750222@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-671750222
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> node creates large diffs with deps.nix, which I'm assuming could be shared across many node projects. However, it is concerning having to merge PRs with 3000+ line diffs frequently.
> [...]
> I think the main argument is that each rust package can't reuse individual packages

I am getting a lot of mileage out of that for personal/work projects, since they share a lot of dependencies at the same minor versions. Builds are generally much faster than with `buildRustPackage`. If packages use a large number of different minor versions, then the benefits of sharing dependencies obviously go away.

Nearly all Rust crates adhere to semver and API breakages are generally considered to be bugs. I think this is due to Cargo's ignoring of lock files in library projects. Changing an API in violation of semver will break a lot of downstream library crates and are therefore quickly caught.

I think it is at least worth experimenting (in a `crate2nix`/`buildRustCrate` approach) with only using the latest version within semver for all crates. This would have several benefits:

- Hugely increase the amount of sharing between derivations.
- Reduce the sizes of diffs in a shared `Cargo.nix` file.
- Reduce eval time of full nixpkgs.

Given that Cargo doesn't lock down dependencies in library crates, I think this will break *far* less than e.g. Python dependencies. Also, AFAIR this is also what the Guix folks do.

That said, I still have some worries:

- Large diffs in a shared Nix file can quickly lead to conflicts between PRs.
- I wonder what having a gazillion crates as real Nix expressions will do to eval time of all of nixpkgs.
- `buildRustCrate` generally leads to more complex derivations. E.g. when you have dependencies that need native libraries, you need to override individual crates, whereas with `buildRustPackage` you can just stash everything in the main derivation's `(native)?BuildInputs`.

**Edit:** after reading @Ma27's comment I realized that I may incorrectly read *can't reuse individual packages* as *can't reuse output paths of built crate derivations*.
