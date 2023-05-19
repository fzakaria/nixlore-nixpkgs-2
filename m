From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 19 May 2023 06:37:56 +0000
Message-ID: <176557.c1554080211@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1554080211
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs modularization.

In the current code, it adds a hook to override the return value. This isn't terrible, but obscures the fact that conceptually the test matrix comes *before* the test, even if both things can be specified in the same module. It also makes it impossible to use the test matrix logic in a context other than the NixOS test framework, or in a combined way.

TODO:
 - Simplify
   - [ ] One option / attr to retrieve `release.nix` attributes (Hydra)
   - [ ] One option / attr to retrieve `nix-build` attributes (also OfBorg and `nix build` with `legacyPackages`)
   - [ ] One option / attr to retrieve flattened attributes (e.g. flake `checks`)
 - Extraction
   - [ ] Factor out the matrix module. I think this is almost done thanks to it being a separate file
   - [ ] Document the matrix system
   - [ ] Test the matrix evaluation independent of the rest of the test framework
 - Integration
   - [ ] Use it with the test framework. `imports` the test framework into it?
   - [ ] Use it with simple build tests, such as the `etc` tests
   - [ ] Update all-tests.nix to use it
   - [ ] Apply it to the entire all-tests.nix? A test suite is just a test matrix where one of the axes is a set of test cases. (And the matrix (or tensor) does not have to be rectangular, boxy, or whatever math term we want to abuse for it. Not all coordinates have to exist. The shape can be irregular. Etc etc.)
       - can be used for e.g. running all tests with busybox
 - [ ] Pass module argument (`choice.<name>.value`) as `specialArgs`
EDIT: Also move it to `lib`, or `modules.generic.matrix` in the flake? There's nothing NixOS-specific about the refactored test matrix concept and module.
