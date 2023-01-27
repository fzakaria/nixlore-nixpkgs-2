From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Fri, 27 Jan 2023 09:40:20 +0000
Message-ID: <192197.c1406255134@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1406255134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/212925

> `nix-env` does not support predicates and assumes plain strings.

Only `nix-env --meta` is affected, not the rest of `nix-env`.

> It's not metadata if you need to evaluate it.

In a lazy language like Nix *everything* needs to be evaluated:
```
$ nix eval --expr 'builtins.trace { x=(x:x) 3; } ""'
trace: { x = <CODE>; }
```
I think you meant to say something like "it's not metadata if you can't run `builtins.toString` on it".  I'm not sure I agree with that either.  Unfortunately `nix-env --meta` does, and it's part of the stable command set (`nix-build`, `nix-instantiate`, `nix-env`) so changing its behavior is the very last resort.

The long-term fix is to fix `isStatic`.  ~~I think I have a short-term fix in the meantime.~~  See https://github.com/NixOS/nixpkgs/issues/212925
