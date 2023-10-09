From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Architecture issue/PR labels to work around missing GitHub text search negation
Date: Mon, 09 Oct 2023 00:19:09 +0000
Message-ID: <259877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259877
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contributors who want to find issues and PRs relevant to themselves currently *can't filter out irrelevant entries* based on strings alone, because GitHub issue/PR search does not support this. For an example (completely arbitrary) which illustrates this, I just tried to exclude issues related to a specific platform by [searching for "is:issue is:open -aarch64-multi"](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+-aarch64-multi). This has exactly the opposite effect: only issues mentioning "aarch64-multi" show up.

The [search documentation](https://docs.github.com/en/search-github/searching-on-github/searching-issues-and-pull-requests) gives a hint to improve the situation:

> Use a minus (hyphen) symbol to exclude results that match a qualifier. For example, to ignore issues created by the "octocat" user, you'd use -author:octocat in your search.

If there were architecture labels for issues (and they were used correctly), such as "arch: aarch64-multi", users would be able to exclude them from search results by including `-label:"arch: aarch64-multi"` in their search.

(This issue applies to basically anything people would want to exclude from their searches, but architecture seems like an obvious place to start.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259877
