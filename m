From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Wed, 20 Jul 2022 06:41:03 +0000
Message-ID: <179961.c1189889358@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1189889358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current nixos-unstable, as I said. [e4d49de](https://github.com/NixOS/nixpkgs/commit/e4d49de45a3b5dbcb881656b4e3986e666141ea9)

Yes, you are totally right.  Thank you for being so patient with me.  When I screw up, which I did here, it's important for me to fully understand what went wrong.

Merge b39924fc776 brought the bug (23ea8b3) but not the fix (1b94ad9) from staging(-next) to master.

My more serious mistake [was thinking](https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1173020777) that changing the pname of a package would tend not to break automated things.  I have always assumed that `pname`s are mainly to make `nix-env`/`nix profile` more convenient for humans to use, so we don't have to reference installed packages by their deriving derivations.  But now I see from the CI failure you linked that home-manager has some neat mechanism for referencing store paths by `pname`, independent of their output address:

```
ExecReload=/nix/store/00000000000000000000000000000000-coreutils-stage4/bin/kill
```

Totally fascinating.  But how do you deal with the situation where the user has two different versions of `coreutils` installed?  That's why I assumed that `pname`s were basically just comments -- because they aren't unique within the store.  When they aren't, `nix-env` and `nix profile` force you to reference them by the store-path of the deriving derivation.

I'll be more careful with `pname`s in the future now that I know they aren't just comment fields for human use.  If I had known that it was possible to reference a store-path by pname I would have insisted on the fix going to staging-next instead of [switching the base branch](https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1173033284).  At that point it still had at least six days to land and still prevent the bug from being visible on master.

I apologize for the breakage I caused here.
