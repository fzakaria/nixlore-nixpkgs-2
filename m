From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 15 Aug 2025 13:17:38 +0000
Message-ID: <105910.r3123833653@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#pullrequestreview-3123833653
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The most important parts of this pull request are the changes to `nixos/doc/manual/administration/rollback.section.md`, `nixos/doc/manual/release-notes/rl-2411.section.md` and `pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh`. Those changes are good. There are some minor improvements that I would make to those files, but for the most part they’re good.

That being said, `nixos/tests/nixos-rebuild-switch.nix` needs work. I tried following [the instructions in the NixOS manual for running NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-running-nixos-tests), but I wasn’t able to run the test by following those instructions.

I created [a branch named `nixos-rebuild/switch-generation-proposals`](https://codeberg.org/JasonYundt/nixpkgs-backup/src/branch/nixos-rebuild/switch-generation-proposals). Here’s what that branch contains:

- A rebased version of the commit from this pull request. I rebased it on a newer revision of the `master` branch (3a160317b15c707539d4211a51c83e01b3bbf370).
- A bunch of [fixup commits](https://git-scm.com/docs/git-commit#Documentation/git-commit.txt---fixupamendrewordcommit) that bring `nixos/tests/nixos-rebuild-switch.nix` into working order.
- A few fixup commits that make minor improvements to the other parts of this pull request.

Each fixup commit contains a detailed explanation for why I think that the change from the fixup commit should be made. Here’s what you can do to review my fixup commits and incorporate some or all of them into this pull request:

Click here to show or hide instructions.
1. Change directory into a clone of the Nixpkgs repository by running this command:

    ```bash
    cd <path to nixpkgs repo>
    ```
1. Make sure that your local copy of the Nixpkgs’s `master` branch is sufficiently up-to-date by running this command:

    ```bash
    git switch master && git pull
    ```
1. Create a local copy of my `nixos-rebuild/switch-generation-proposals` branch by running this command:

    ```bash
    git remote add codeberg-JasonYundt https://codeberg.org/JasonYundt/nixpkgs-backup.git && git fetch codeberg-JasonYundt && git switch --track codeberg-JasonYundt/nixos-rebuild/switch-generation-proposals
    ```
1. Read through the fixup commits and the code that they change. I recommend using `git log --reverse --patch master..` to read through the commits, but it doesn’t really matter how you do it.

1. If there are any fixup commits that you don’t like, then use `git rebase --interactive` to drop those fixup commits.

1. If there are any fixup commits that you do like, then incorporate them into this pull request by following these instructions:

    1. Figure out the hash for the first commit in the `nixos-rebuild/switch-generation-proposals` branch by running this command:

        ```bash
        git cherry -v master HEAD | head --lines=1
        ```
    1. Squash the commits in your local copy of the `nixos-rebuild/switch-generation-proposals` branch by running this command:

        ```bash
        git rebase --autosquash <hash>^
        ```
    1. Switch to your local `nixos-rebuild/switch-generation` branch by running this command:

        ```bash
        git switch nixos-rebuild/switch-generation
        ```
    1. Make your local `nixos-rebuild/switch-generation` branch the same as your local `nixos-rebuild/switch-generation-proposals` branch by running this command:

        ```bash
        git reset --hard nixos-rebuild/switch-generation-proposals
        ```
    1. Push a new version of this pull request by running this command:

        ```bash
        git push --force
        ```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 105910`
Commit: `79c579c37c119892647875fb53bb69f98e7d39b4`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixos-rebuild
