From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Fri, 18 Nov 2022 06:33:15 +0000
Message-ID: <193682.rc1026072464@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975864@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1026072464
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/update.sh b/pkgs/development/tools/marksman/update.sh
> @@ -0,0 +1,18 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
> +#shellcheck shell=bash
> +
> +set -eu -o pipefail
> +shopt -s inherit_errexit
> +
> +version=$(curl -s https://api.github.com/repos/artempyanykh/marksman/releases/latest | jq -r .tag_name)

Just a note. I noticed this `${GITHUB_TOKEN:+"-u \":$GITHUB_TOKEN\""}` in some places in nixpkgs, but I think it's just wrong. This substitution expands to one word: `'-u ":$GITHUB_TOKEN"'`. Correct substitution `${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"}` expands to two words: `'-u'` and `':$GITHUB_TOKEN'`.

You can test it:

```bash
stas@server2:~$ a="aa bb"
stas@server2:~$ set -x
stas@server2:~$ : ${a:+"-u \":$a\""}
+ : '-u ":aa bb"'
stas@server2:~$ : ${a:+-u ":$a"}
+ : -u ':aa bb'
```

In essence with `${GITHUB_TOKEN:+"-u \":$GITHUB_TOKEN\""}` curl will use username `' "'` (space and quote) and password `'$GITHUB_TOKEN"'` (with quote at the end). Token will be invalid.

Also I didn't find any mentioning of `GITHUB_TOKEN` in nixpkgs doc, but I found `GITHUB_API_TOKEN` in some places. Probably better to be consistent here.
