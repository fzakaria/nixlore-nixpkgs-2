From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Mon, 24 May 2021 09:18:52 +0000
Message-ID: <124237.c846907539@nixpkgs.nixlore.dev>
In-Reply-To: <124237@nixpkgs.nixlore.dev>
References: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237#issuecomment-846907539
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a commit for this in parallel, and I'll duplicate over the commit message from it, since it gives a little more background on why I think this is the right change:
```
nixos/nix-daemon: always use 'extra-sandbox-paths'

Using the 'cfg.sandboxPaths' option with 'sandbox-paths' doesn't
actually seem like a good idea.

The docs suggest putting things like '/dev/$x' in there, but doing so
will break nix because it will override the default '/bin/sh=...' path,
which is important for quite a few things.

This change makes it so when a user wants to add a sandbox path,
we always use the 'extra-' mechanism to ensure they don't lose nix's
baked in default '/bin/sh'.

This also gives consistent behavior between nix 2.3 and 2.4 for that
setting I believe.

This is motivated by a recently merged commit
(https://github.com/NixOS/nixpkgs/pull/123970) causing a regression for
me, where after a nixos rebuild I was unable to build derivations due to
missing a working /bin/sh in my nix sandbox.
```
> Do we also need to bump nixUnstable

`nixUnstable` already contains the referenced commit ("Fix appending to Setting<StringSet>"), so I don't think we have to?
