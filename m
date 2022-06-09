From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [nixos-21.05] autoPatchelfHook: fix packages that use stdenvNoCC
Date: Thu, 09 Jun 2022 19:56:59 +0000
Message-ID: <176785.c1151560937@nixpkgs.nixlore.dev>
In-Reply-To: <176785@nixpkgs.nixlore.dev>
References: <176785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176785#issuecomment-1151560937
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` fails with eval error, like ofborg, but running `nix-env --option system x86_64-linux -f /path/to/nixpkgs -qaP --xml --out-path --show-trace` works fine. (That's the same command as `nixpkgs-review` uses.) I also ran `nixpkgs-review` on a trivial diff (whitespace) on release-21.05 to compare, and it fails there too. I'm unsure what's going on, perhaps it mistakes the target branch?

Anyway, `nixpkgs-review`  produced a build.nix expression which lists 918 changed packages. Out of these, this PR causes two new failures:

* filebot
* fishnet

The failure mode is that these packages contain freebsd libraries, on linux(!), which obviously patchelf has problems resolving. (In other words, this uncovers two packaging bugs.)

I plan to land this PR in a few days, unless there are objections.
