From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Sun, 21 May 2023 22:38:55 +0000
Message-ID: <206915.r1435603016@nixpkgs.nixlore.dev>
In-Reply-To: <206915@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#pullrequestreview-1435603016
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `developDerivation` attribute must be removed or replaced.

We should avoid adding attributes to all derivations unconditionally, as they have a real performance overhead.
This attribute does not need to be on the derivation, especially as it should be replaced by a different feature's attribute. (Similar but different)

You could either move this logic into a stand alone function. This way it doesn't have a significant evaluation performance cost. I don't know how easy or reliable that would be. Alternatively and preferably, you could resolve the tech debt by making `nix develop` (almost) obsolete with this attribute. `nix develop` should evolve into a very light weight entrypoint.
- See discussion at https://github.com/NixOS/nix/issues/7501

Concretely, `developDerivation` should instead be called `devShell` and it should be a derivation that outputs a directory containing files that would make the CLI logic trivial; at least
 - an executable (e.g. a script) that starts the shell
 - a file with environment variables; language neutral, e.g. JSON
 - a shell script that can be loaded into bash (loading stdenv, etcetera)
 - it should NOT be loadable into `nix develop` or `nix-shell`, as that conflicts with the other goals and it would perpetuate the use of Nix's hardcoded, legacy implementation.

When it provides these output files, it is a step toward fixing the `nix develop` architecture; not just a band aid that we should remove later.

Until these changes are implemented, it does not provide a good foundation for such a prominent feature.
