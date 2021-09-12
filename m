From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update the documentation for how staging-next works
Date: Sun, 12 Sep 2021 08:33:49 +0000
Message-ID: <137501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137501
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for the staging-next branch [currently says](https://github.com/NixOS/nixpkgs/blob/92e25e5adad07a1163540bba038c1f31d7cc9532/doc/contributing/submitting-changes.chapter.md#staging-next-branch-submitting-changes-staging-next-branch)

> #### 19.7.3. Staging-next branch
>
> The staging-next branch is for stabilizing mass-rebuilds submitted to the staging branch prior to merging them into master. Mass-rebuilds must go via the staging branch. It must only see non-breaking commits that are fixing issues blocking it from being merged into the master branch.
>
> If the branch is already in a broken state, please refrain from adding extra new breakages. Stabilize it for a few days and then merge into master. 

The "must only see non-breaking commits that are fixing issues blocking it from being merged into the master branch" is not at all how staging-next actually works today.  Mesa updates always go to staging-next, and so do small updates that depend on other things in staging-next that haven't reached master yet, e.g. #137430.

I don't mind if this is the way staging-next works now, but I do mind that the documentation doesn't reflect this use, because it means that people who have read and are trying to follow the rules in the manual are using a different, more restrictive set of rules from everybody else.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137501
