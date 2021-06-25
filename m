From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport action: Automatically delete old branches
Date: Fri, 25 Jun 2021 13:56:29 +0000
Message-ID: <128105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128105
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if the GitHub action for backports would automatically delete branches in NixOS/nixpkgs after merging or closing PRs (or if we had another GH action that deletes old `backport-*` branches without an open PR). It might also be desirable to create the branches in a different repository (that way the backport action might not even need write access to Nixpkgs).

Initially I didn't know that I had to delete these branches manually (https://github.com/NixOS/nixpkgs/pull/127458#issuecomment-865003289) but even if one knows this it requires an additional manual step that might be easy to miss once in a while.

Ideally https://github.com/zeebe-io/backport-action would handle this and GitHub would offer a PR setting to delete the source branch after merging (like GitLab does: https://docs.gitlab.com/ee/user/project/merge_requests/getting_started.html#deleting-the-source-branch).
Since that's unlikely to happen anytime soon we could write a GitHub action that runs periodically and deletes all branches matching `backport-[0-9]+-to-release-[0-9]{2}\.[0-9]{2}` that are associated with a merged PR (or something like that).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128105
