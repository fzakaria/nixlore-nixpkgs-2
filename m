From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elmPackages.elm-language-server: 2.4.1 -> 2.5.0
Date: Mon, 03 Oct 2022 13:28:03 +0000
Message-ID: <194221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194221
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I ran `./generate-node-packages.sh`.
Which upgraded elm-lsp from 2.4.1 to 2.5.0, but also updated lots of other things.
But i git diff - grepped for the other packages in `node-packages.json` and none of them got changed it seems.

###### Things done
```
./generate-node-packages.sh
```
Then changed to root and built it with:
```
nix build '.#elmPackages.elm-language-server'
```
then added it to my lsp config in vim:
```
        "elmLS": {
            "command": "/nix/store/bzy3mrn7ik1nqaxjb7q3fy8kcz678caf-_at_elm-tooling_slash_elm-language-server-2.5.0/bin/elm-language-server",
            "filetypes": ["elm"],
            "rootPatterns": ["elm.json"],
            "initializationOptions": {
                "elmFormatPath": "elm-format",
                "elmTestPath": "elm-test",
                "elmReviewPath": "elm-review"
            }
        }

```
And it seems to work fine.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194221
base-commit: 84e853631222e5566dda7273ad816708bae33683
