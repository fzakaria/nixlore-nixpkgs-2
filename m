From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Mon, 30 Nov 2020 05:09:59 +0000
Message-ID: <105243.c735548666@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-735548666
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p git meld gitAndTools.gh

trap "kill 0" SIGINT SIGTERM EXIT

PR="$1"

gh pr checkout "$PR"
MB="$(git merge-base HEAD master)"

nix-build pkgs/top-level/release.nix -A manual
CONVERTED_MAN="$(readlink result)"

git checkout "$MB"

nix-build pkgs/top-level/release.nix -A manual
MB_MAN="$(readlink result)"

nix-shell -p python3 --run "python3 -m http.server 8000 --directory $MB_MAN/share/doc/nixpkgs" &
nix-shell -p python3 --run "python3 -m http.server 8001 --directory $CONVERTED_MAN/share/doc/nixpkgs" &

"$BROWSER" localhost:8000/manual.html
"$BROWSER" localhost:8001/manual.html

meld "$MB_MAN/share/doc/nixpkgs/manual.html" "$CONVERTED_MAN/share/doc/nixpkgs/manual.html" &

sleep 5
read -r -p "Press enter to exit."
```

Requires that you have GitHub's `gh` CLI program set up.

Then you call it with a PR number.
```
./review-docs.sh 105021
```

I made a script to review doc PRs. cc @jtojnar
