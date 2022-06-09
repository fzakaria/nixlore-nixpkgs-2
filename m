From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 07:15:07 +0000
Message-ID: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is still a bit rough... but hey, at long last we're not patchelfing Debian binaries.  I would like to solicit feedback from @sternenseemann and @cdepillabout in particular (as well as anybody else who is interested).

Obviously the optimal solution would be to get purescript working within the `hackage2nix`-generated `pkgs/development/haskell-modules` system, but I'm not sure that's feasible.  I assert that this solution (and its fairly bloaty 212-package closure) may not be ideal, but is better than rebundling binaries.

An earlier draft of this PR kept the old (binary) expression while adding the new one.  I switched to deleting the old expression simply to make the PR more readable; if people want to keep both versions just let me know (including guidance on how to organize them) and I'll update the PR.

Big thank-you to @rhendric for so [patiently explaining](https://github.com/purescript/purescript/issues/4350#issuecomment-1149502722) to me the final trick that made this all work.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176998
base-commit: 480074c657cfa08ad9af6ef30ed3caa39c0d5974
