From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking Issue: transfer essential repositories to haskellPackages infra to the NixOS organisation
Date: Sun, 06 Jun 2021 17:20:19 +0000
Message-ID: <125980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125980
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few haskell packages released on hackage and being managed in GitHub repositories in @peti's account which are tightly coupled with `cabal2nix` and/or the haskell infrastructure in nixpkgs. Future development for our haskell infrastructure in nixpkgs will require touching those repositories and releasing new versions to hackage. Such changes would be implementing changes to the package set generation (<https://github.com/NixOS/cabal2nix/issues/499>, <https://github.com/NixOS/cabal2nix/issues/497>) or adding a new platform (like `aarch64-darwin` in the near future).

The repos in question are (feel free to add any I've missed):

* [x] <https://github.com/peti/distribution-nixpkgs> (hackage: <https://hackage.haskell.org/package/distribution-nixpkgs>)
* [x] <https://github.com/peti/jailbreak-cabal> which is used for all `doJailbreak` overrides (hackage: <https://hackage.haskell.org/package/jailbreak-cabal>)
* [x] <https://github.com/peti/language-nix> (hackage: <https://hackage.haskell.org/package/language-nix>)
* [x] <https://github.com/peti/hackage-db> (hackage: <https://hackage.haskell.org/package/hackage-db>)
* [x] <https://github.com/peti/package-list>

I don't think we *currently* would need access to all of the repositories, but I think it'd be a good idea to give @NixOS/haskell access to them, so we won't have to bother @peti whenever we have to change something for day-to-day nixpkgs operation.

As for what should be done I think it is a case of:

* Adding the members of the haskell team as maintainers for the respective packages on hackage. Unfortunately we can't create an equivalent of the team there, so these lists will have to be updated manually. For that purpose we'll need to collect the hackage usernames of everyone involved.
* Enable the haskell team to commit to the respective repositories either by
  * forking them into the NixOS organisation and using them as a new upstream or
  * transferring the repositories to the NixOS organisation.

Any comments and concerns are welcome!

cc @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125980
