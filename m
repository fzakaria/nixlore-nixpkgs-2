From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toPythonModule(toPythonApplication) could add(remove) python version prefixes in the store path
Date: Sat, 06 Jun 2020 17:37:50 +0000
Message-ID: <89593.c640094350@nixpkgs.nixlore.dev>
In-Reply-To: <89593@nixpkgs.nixlore.dev>
References: <89593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89593#issuecomment-640094350
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, adding it to `passthru.name` was on purpose to avoid the rebuild.

Then we at very least need to correct the comment: `passthru.name` does not change the store path.

> Was this a question, or do you think something should be changed?

I'm not entirely sure if this needs to be changed, but it seems like it only avoids rebuilds in a minority of cases. Here is a crude way to check for this:
```
cat pkgs/top-level/python-packages.nix | awk -v ORS= '/=.*toPythonModule/ { print "(with import ./. {}; " $1 " == python3Packages." $1 ")\0"; }' | xargs -0 -n1 nix eval
```
The way I see it, we could commit either to having python version prefixes clearly visible in the store paths, or we could commit to reducing rebuilds. Right now we only do a little bit of the latter.
