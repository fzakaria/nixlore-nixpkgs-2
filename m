From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Tue, 11 Aug 2020 06:10:23 +0000
Message-ID: <89563.c671748770@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-671748770
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> node creates large diffs with deps.nix, which I'm assuming could be shared across many node projects. However, it is concerning having to merge PRs with 3000+ line diffs frequently.

OTOH, npm-builds aren't as reproducible as you might think: https://github.com/NixOS/nixpkgs/pull/76618 (and all the previous hash-fixes).

Doesn't yarn have content hashes in its lock-file? We could use those as well to fetch dependencies we analyze at eval-time (thus no need for big lock-files) and then build a `node_modules/` directory.

> For the specific use case of cargo vendor shas, I think it perfectly acceptable to have the current "abuse" of fixed-output derviations. The Cargo.lock already contains a lot of logic around verifying the contents of each package used, and is likely to be very reproducible. I think the main argument is that each rust package can't reuse individual packages

Sooner or later we may want to use something like [edolstra/import-cargo](https://github.com/edolstra/import-cargo/). As you correctly pointed out, we can use the content-hashes from Cargo.lock for that.

> One issue I can see with cargo as well, is that it allows for many versions of the same package to be used by a single build (dependencies may require different versions). This may not be much of an issue with "stable" packages, but it could an issue if many beta/unstable packages require creating a need for 10's of the same package to be kept around.

Why is that a problem? If we recreate a vendor-directory with the same semantics cargo does, it should be fine, right?
