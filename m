From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vault-ssh-helper: init at 0.2.1, nixosTests.vault-ssh-helper: init
Date: Sat, 24 Feb 2024 16:17:08 +0000
Message-ID: <252973.c1962413229@nixpkgs.nixlore.dev>
In-Reply-To: <252973@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973#issuecomment-1962413229
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still two things left to do:

`pkgs/by-name` is now required for new packages (it wasn't when you initially created this PR).

Meaning you will have to move `pkgs/tools/security/vault-ssh-helper/default.nix` to `pkgs/by-name/va/vault-ssh-helper/package.nix` and remove its import from `pkgs/top-level/all-packages.nix`.
See https://github.com/NixOS/nixpkgs/pull/252973#discussion_r1339823068

And you will need to squash/rebase your 5 commits to comply with our [commit conventions](https://github.com/NixOS/nixpkgs/blob/7af2bd3d416b24392cba207440df65efd8642cc7/CONTRIBUTING.md#commit-conventions), so you only have 3 commits again.

`maintainers: add lpostula` and `nixosTests.vault-ssh-helper: init` can stay as is.

`vault-ssh-helper: init at 0.2.1` to be squashed with both `Update pkgs/tools/security/vault-ssh-helper/default.nix` commits (and potentially the not-yet-created `pkgs/by-name` one).

---

I'll mark this PR as draft again to prevent accidental mass-pings via GitHub's codeowners feature in case a rebase goes sideways.
This happens from time to time.

If you need any help, or want me to rebase your commits for you, just let me know :)
