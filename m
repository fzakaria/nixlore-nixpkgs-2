From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.62.3 -> 1.66.0
Date: Mon, 04 Apr 2022 19:11:47 +0000
Message-ID: <167166.r930837528@nixpkgs.nixlore.dev>
In-Reply-To: <167166@nixpkgs.nixlore.dev>
References: <167166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167166#pullrequestreview-930837528
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like the linux builds are failing: 
* https://github.com/NixOS/nixpkgs/pull/167166/checks?check_run_id=5816063257
* https://github.com/NixOS/nixpkgs/pull/167166/checks?check_run_id=5816068938

The darwin builds have the same issue, but don't seem to be pure. My guess would be that it looks like vscode-ripgrep got renamed to @vscode/ripgrep (https://www.npmjs.com/package/@vscode/ripgrep), so maybe the file path it uses to find ripgrep just needs to be updated.
