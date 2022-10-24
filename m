From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:50:58 +0000
Message-ID: <184394.r1152422939@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#pullrequestreview-1152422939
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I fear that part of your PR is already integrated in master (rebasing onto master will make changes in here disappear)

Also cmdliner is already 1.1
```
nix-repl> ocamlPackages.cmdliner.version
"1.1.1"

nix-repl> ocamlPackages.cmdliner_1_1.version
"1.1.1"
```

What you can do: for each comment (I skipped some) mentioning another PR. Open a PR with this change. After that rebase this branch. Only small set should persist. For instance this one still use cmdliner 1. So you could focus this PR in removing cmdliner 1 0 and patching all package that explicitly require cmdliner_1_0

pkgs/development/tools/ocaml/ocp-build/default.nix
