From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix build on darwin
Date: Sat, 20 Jun 2020 23:27:43 +0000
Message-ID: <91198.r434459357@nixpkgs.nixlore.dev>
In-Reply-To: <91198@nixpkgs.nixlore.dev>
References: <91198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91198#pullrequestreview-434459357
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah, this is my bad, oops. I forgot that `Alacritty.app` is generated in the `postBuild` using a Makefile (which isn't called with the `--target` flag as `buildRustPackage` now uses). It only worked prior to merging https://github.com/NixOS/nixpkgs/pull/82342 because `releaseDir` was the same as `target/release`...

Maybe we could `sed` that flag into the Makefile, so there aren't two compilations happening? Either way, thanks for catching this.

(I forgot borg does actually build on Darwin if the submitter is a trusted user, which is why I pinged it to build above... oops x2.)
