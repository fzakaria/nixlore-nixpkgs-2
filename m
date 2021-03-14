From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 7.4.0 -> 7.5.0
Date: Sun, 14 Mar 2021 16:12:28 +0000
Message-ID: <116142.c798933941@nixpkgs.nixlore.dev>
In-Reply-To: <116142@nixpkgs.nixlore.dev>
References: <116142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116142#issuecomment-798933941
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

After:
```console
nix-store -r /nix/store/30kzmsi19srfy2ckvn5c2mndpzhw6ldx-git-town-7.5.0 \
  --option binary-caches 'https://cache.nixos.org/ https://nix-community.cachix.org/' \
  --option trusted-public-keys '
  nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
```
This:
```console
$ git-town
Git Town makes software development teams who use Git even more productive and happy.

It adds Git commands that support GitHub Flow, Git Flow, the Nvie model, GitLab Flow, and other workflows more directly,
and it allows you to perform many common Git operations faster and easier.

Usage:
  git-town [command]

Available Commands:
  abort                Aborts the last run git-town command
  alias                Adds or removes default global aliases
  append               Creates a new feature branch as a child of the current branch
  completions          Generates auto-completion scripts for Bash, zsh, fish, and PowerShell
  config               Displays your Git Town configuration
  continue             Restarts the last run git-town command after having resolved conflicts
  diff-parent          Shows the changes committed to a feature branch
  discard              Discards the saved state of the previous git-town command
  hack                 Creates a new feature branch off the main development branch
  help                 Help about any command
  kill                 Removes an obsolete feature branch
  main-branch          Displays or sets your main development branch
  new-branch-push-flag Displays or sets your new branch push flag
  new-pull-request     Creates a new pull request
  offline              Displays or sets offline mode
  perennial-branches   Displays your perennial branches
  prepend              Creates a new feature branch as the parent of the current branch
  prune-branches       Deletes local branches whose tracking branch no longer exists
  pull-branch-strategy Displays or sets your pull branch strategy
  rename-branch        Renames a branch both locally and remotely
  repo                 Opens the repository homepage
  set-parent-branch    Prompts to set the parent branch for the current branch
  ship                 Deliver a completed feature branch
  skip                 Restarts the last run git-town command by skipping the current branch
  sync                 Updates the current branch with all relevant changes
  undo                 Undoes the last run git-town command
  version              Displays the version

Flags:
      --debug   Developer tool to print git commands run under the hood
  -h, --help    help for git-town

Use "git-town [command] --help" for more information about a command.
$ git-town version
Git Town v0.0.0-test (today)
```
