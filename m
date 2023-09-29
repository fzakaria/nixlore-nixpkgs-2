From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Fri, 29 Sep 2023 01:30:56 +0000
Message-ID: <251333.c1740190538@nixpkgs.nixlore.dev>
In-Reply-To: <251333@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#issuecomment-1740190538
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This draft is good start, but a valid method of testing:

1. add `fasm` to `python-packages`
2. `nix build .#python3Packages.fasm`

Your use of the REPL is interesting, but unfortunately didn't execute the
package you had written here. I'm not positive but I think you might have been
building the other fasm (_flat_ assembler) existing in nixpkgs. Hence there
being no python libraries in the result.

I've taken a stab at packaging this in an out-of-band repo for the time being:
https://github.com/openXC7/toolchain-nix/pull/6

The upstream being inactive with a failing test suite also doesn't bode well for
this package being upstreamed, at the moment.
