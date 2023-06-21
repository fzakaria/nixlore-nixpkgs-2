From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Wed, 21 Jun 2023 20:55:50 +0000
Message-ID: <236367.c1601664163@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1601664163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also no fan of that. Manually interacting with string contexts is hacky, we shouldnt.

I agree.  However:

> What's the problem you're trying to solve here?

There is a legitimate problem/need here.

There is an analogy between the Nix store and a memory-heap garbage collector.

Most memory garbage collectors have the concept of a "weak reference" -- if an object has only weak references pointing to it (but not ordinary/strong references), it can be garbage collected, and those weak references become `null` or something similar.

Nix doesn't have weak references.  I think they would be the right solution to the excessive closure size issues that @SuperSandro2000 is seeing.  `X-Restart-Triggers` should be a *weak reference*.

We should probably take some time to think about what it would mean for Nix to have weak references, and implement them carefully.  I'm not entirely sure what the weak-reference storepath should be, but my first guess is that it should be a symlink.  Then we would have to teach Nix that if a store symlink is marked as being a weak reference, it should *not* be followed when tracing from the GC roots.  Broken symlinks can already exist in UNIX; normal UNIX tooling has to cope with them, so they are a natural way to represent weak references which have been GC'd.  Also (most important): if the target of the symlink is added back into the store, we don't need to do anything -- the link becomes "unbroken" with no extra action, and is immutable at all times (if we had to *change* the symlink that would be a big problem).

So I think really all we need is a way of marking a top-level symlink in the Nix store with "never follow this link when tracing GC roots".
