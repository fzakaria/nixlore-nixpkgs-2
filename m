From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add ts-node
Date: Tue, 12 Apr 2022 11:12:29 +0000
Message-ID: <168297.r939371418@nixpkgs.nixlore.dev>
In-Reply-To: <168297@nixpkgs.nixlore.dev>
References: <168297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168297#pullrequestreview-939371418
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@onny : Ok now works fine:

```bash
$ gh pr checkout 168297From github.com:NixOS/nixpkgs
 * branch                    refs/pull/168297/head -> FETCH_HEAD
Already up to date.

$ nix-shell -I nixpkgs=. -p nodejs -p nodePackages.npm -p nodePackages.typescript -p nodePackages.ts-node --run 'ts-node --help'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring

Usage: ts-node [options] [ -e script | script.ts ] [arguments]

Options:

  -e, --eval [code]               Evaluate code
# ..
```

About this file skipping, I am not certain what is the policy here. Do we have some automation to generate it automatically? If not, when will it be re-generated?

Reviewed-by: jraygauthier <jraygauthier@users.noreply.github.com>
