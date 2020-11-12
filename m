From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Thu, 12 Nov 2020 06:21:11 +0000
Message-ID: <103560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This PR attempts to address #72464 by packaging `clojupyter`.

It almost works, but there is some kind of Java issue making the final JAR file unable to run. It seems to be a classpath issue, and it doesn't happen when building outside of Nix. When you try to run the JAR file inside the `buildPhase` right after building it, you get `java.lang.NoClassDefFoundError: io/simplect/compose$?`. As far as I can tell, it's trying to load a class that doesn't exist (and has a name that's a single question mark?). In a weird way this is a bit like issue https://github.com/NixOS/nixpkgs/issues/75011 due to the extraneous question mark.

I'm hoping someone familiar with Clojure in Nix can help push this over the finish line. A few pings:

* @bendlas I saw you on a few other Clojure issues/authoring [dwn](https://github.com/webnf/dwn). Any chance you could take a look? If `dwn` would be suitable for packaging this I'd be happy to switch to it as well.
* @PlumpMath, author of #72464

###### Why does this use a fixed-output derivation?

I tried to find a more Nix-y way to do this, but building Clojure applications in Nix is a little tricky at the moment as discussed here: https://discourse.nixos.org/t/maintained-usable-tooling-for-building-clojure-projects-in-nix/1556/9.
* I tried using `mvn2nix`, but hit some blockers and filed an issue there
* I tried using `clj2nix`, but had trouble figuring out how to use it with Leiningen
* I think the FOD should be okay, because the dependencies are nailed down in `deps.edn` and the `lein` build (combined with the use of `strip-nondeterminism`) should therefore be reproducible. However in practice I'm seeing it get different hashes on each build, which raises another question about whether `lein uberjar` can be made reproducible.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions (Ubuntu)
- [N/A] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [N/A] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [N/A] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [N/A] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103560
base-commit: 1079e282c01369995b43c728ece6783b05e574b6
