From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development/compilers: stdenv.lib -> lib
Date: Fri, 22 Jan 2021 17:25:18 +0000
Message-ID: <110465.c765568515@nixpkgs.nixlore.dev>
In-Reply-To: <110465@nixpkgs.nixlore.dev>
References: <110465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110465#issuecomment-765568515
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for verifying these changes don't cause regressions, do you mind doing:
```
TMPDIR=$(mktemp -d)
nix-instantiate --readonly-mode --eval --strict --show-trace --json ./maintainers/scripts/find-tarballs.nix --arg expr 'import ./maintainers/scripts/all-tarballs.nix' > $TMPDIR/tarballs.json
```
