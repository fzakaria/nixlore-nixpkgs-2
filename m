From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflow/reviewdog: Add shellcheck GitHub Action
Date: Wed, 02 Dec 2020 02:38:04 +0000
Message-ID: <105641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105641
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's been some interest in running Shellcheck as part of the review workflow on discrete .sh scripts as a review aid. In particular, this would cover stage-1-init.sh and stage-2-init.sh.

The use of reviewdog here is to parse the output of Shellcheck and, crucially, *only report failures on lines modified by the PR author*, which allows for this to be introduced now and for Shellcheck lint failures to gradually be driven down over time (or through a separate concerted effort).

This is run in the default `github-pr-check` mode. If we used the `github-pr-review` mode instead then Shellcheck's suggestions would be in the form of review comments, but I don't think the tradeoff is worth it (and I don't really like the automatically generated commits that GitHub generates when you accept review comments...).

cc @SuperSandro2000 @grahamc 

[WIP, but deliberately not draft so codeowners see it]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105641
base-commit: a760e6c8c63cfd970b04eaf732b0832b38c58826
