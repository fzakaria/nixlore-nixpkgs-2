From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development/compilers: stdenv.lib -> lib
Date: Sat, 23 Jan 2021 01:09:03 +0000
Message-ID: <110465.c765807152@nixpkgs.nixlore.dev>
In-Reply-To: <110465@nixpkgs.nixlore.dev>
References: <110465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110465#issuecomment-765807152
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for verifying these changes don't cause regressions, do you mind doing:
> 
> ```
> TMPDIR=$(mktemp -d)
> nix-instantiate --readonly-mode --eval --strict --show-trace --json ./maintainers/scripts/find-tarballs.nix --arg expr 'import ./maintainers/scripts/all-tarballs.nix' > $TMPDIR/tarballs.json
> ```

Thanks, I'm using this to find eval errors in my autofixing script now.
