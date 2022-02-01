From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] (vscode|vscodium)-fhs: fix missing desktop icon
Date: Tue, 01 Feb 2022 13:19:40 +0000
Message-ID: <157695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157695
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #129955

The issue was that only `share/application/*.desktop` were symlinked, but not the icon which was in `share/pixmap`.

I choose to symlink the whole `share` directory instead of explicitly listing `share/applications/*` and `share/pixmaps/*` for future proofing. New versions might add man pages, autocompletions, vector icons etc, so this way, it'll work fine.

If this PR is good, I'd like to backport it to `release-21.11`.

Maintainers and relevant contributors:
@eadwu @synthetica @maxeaubrey @bobby285271  @turion @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157695
base-commit: 00621cad4f5a1ed2a824f5b9e004cf765fcbc322
