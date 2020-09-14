From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: do not install distributed zsh completion
Date: Mon, 14 Sep 2020 22:22:03 +0000
Message-ID: <98010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98010
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

PR #79578 installs Git's own Zsh completion script without much justification. This is not necessary as Zsh already provides completion for Git by default, and it is much better than Git's own Zsh completion (which is based on Bash completion).

Also, a quick search shows that other mayor distros do not install Git's own Zsh completion neither (which would be in `/usr/share/zsh/site-functions/_git`).

- [Debian doesn't](https://packages.debian.org/buster/amd64/git/filelist)
- [Ubuntu doesn't](https://packages.ubuntu.com/focal/amd64/git/filelist)
- [Fedora doesn't](https://src.fedoraproject.org/rpms/git/blob/master/f/git.spec)
- [Arch doesn't](https://www.archlinux.org/packages/extra/x86_64/git/files/)
- [Gentoo doesn't](https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-vcs/git/git-2.28.0.ebuild)

The only one I can find that are doing it is [Homebrew](https://github.com/Homebrew/homebrew-core/blob/master/Formula/git.rb), but trying to reason with those maintainers is an exercise in futility.

So, please, revert the PR. Otherwise Git's own completion will be first in the `fpath` and picked instead of the default and better Zsh-provided Git completion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98010
