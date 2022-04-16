From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Sat, 16 Apr 2022 19:29:15 +0000
Message-ID: <168954.c1100738600@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1100738600
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a better redacting of the commit message:

----------

This commits changes the Emacs wrapper, in order to preload all autoload definitions when built with additional packages. The list of all definitions is generated at build-time. Packages do not need to be (require)d for them to work.

Before this change, a code like 

```
nix-shell -I "nixpkgs=$PWD" -p "emacs.pkgs.withPackages(e:[e.magit])"  --run "emacs -Q -nw -f magit"
```

will fail with the message `Error: "Symbol’s function definition is void: magit"`

After the change, the same code above will open Emacs with magit enabled.

A slightly longer startup time of ~10ms was detected in local, informal experiments.
