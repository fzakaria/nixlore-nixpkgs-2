From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Sat, 19 Sep 2020 23:10:00 +0000
Message-ID: <98304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces https://github.com/NixOS/nixpkgs/pull/59372 and fixes #57609.

I decided to abandon the asyncio_pool library since it seemed buggy and just went with plain asyncio from standard library.
I also managed to figure out how to make the updates work without any changes to `passthru.updateScript` necessary.

## How to best use this to update GNOME
0. Choose a base commit, for example `channels/nixos-unstable` branch.
1. Run the tool `nix-shell maintainers/scripts/update.nix --argstr maintainer jtojnar --argstr commit true`
2. Read the changelogs spit out by `nix run github:jtojnar/what-changed between-commits <base-commit>` ([currently](https://github.com/jtojnar/what-changed/issues/2) only support projects hosted on GNOME servers)
3. Fix expressions that do not build and then use `git commit --fixup &lt;package&gt;`Tab`` to create a fixup commit. (Or `--squash` to be able to add extra content to the old commit message.)
4. Push to `gnome-3.38` branch
5. Before merging, run `git rebase --interactive --autosquash <base-commit>`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98304
base-commit: 684d691c6e9d49d3aab96f4053d011c225aa75bf
