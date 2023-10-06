From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create a CI workflow which checks if a PR conflicts on select branches
Date: Fri, 06 Oct 2023 08:09:27 +0000
Message-ID: <259345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259345
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes a PR which targets master already has a conflicting change on either staging-next or staging.

This workflow would lessen the merge conflicts from the periodic `master -> staging-next -> staging` merges

No need to check staging PRs because master is merged to staging periodically therefore GitHub can show the merge conflict.

The workflow should do something like this

Merge commits from a PR targeting master to the staging branches.
Run `git diff` if the merge failed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259345
