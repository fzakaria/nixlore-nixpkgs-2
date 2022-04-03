From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Sun, 03 Apr 2022 12:08:11 +0000
Message-ID: <163374.c1086852809@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1086852809
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix is neither released nor in nixpkgs AFAICT.

The "fix" doesn't unbreak `<REPEAT>`, it just avoids generating it (and you need the workaround mentioned above, or to roll back your user profile to a version without `<REPEAT>`, to get rid of `<REPEAT>` in the first place).

But AFAICT it did get into nixpkgs:
```console
$ cat /run/current-system/nixos-version
22.05pre362644.1ec61dd4167
$ nix repl
Welcome to Nix 2.7.0. Type :? for help.

nix-repl> let x = ["foo"]; in [ x x ]
[ [ ... ] «repeated» ]

nix-repl> :q
```
The `«repeated»` comes from https://github.com/NixOS/nix/pull/6296 - it would've been `<REPEAT>` before.

**EDIT**: comment hidden because it was very confused, see https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1086903595.
