From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make derivation fix error message on missing pname or version
Date: Sun, 21 Feb 2021 13:06:21 +0000
Message-ID: <113774.c782855265@nixpkgs.nixlore.dev>
In-Reply-To: <113774@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774#issuecomment-782855265
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could use the --show-trace option : 

```sh
nix-build -A nixosTests.override --show-trace 2>&1 | grep -E "^while evaluating anonymous function at" | sed -E "s=while evaluating anonymous function at (/.*)*:[0-9]*:[0-9],.*called from.*=Please fix \1=g"
```
Seems to do the trick, I get `Please fix /home/scott/GIT/NixPkgs/pkgs/tools/security/doas/default.nix`

(this is the override test from above and I've manually removed the version attribute from doas' derivation)
