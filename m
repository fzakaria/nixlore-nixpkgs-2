From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Sat, 08 Jul 2023 14:14:11 +0000
Message-ID: <241481.c1627327281@nixpkgs.nixlore.dev>
In-Reply-To: <241481@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#issuecomment-1627327281
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the old option also no longer exists, right?

That's not really the case. They do stick around. The fact renames are implemented by a module instead of a built-in feature sort of hints at that, but is by no means obvious.

Normally it's not a problem because we don't take `config` and then serialize the whole thing to a configuration file. When you use RFC 42 `settings` (ie `freeformType` and/or `attrsOf`) that changes and it becomes a problem.


> So is the problem here that the option is a child of `settings`, which is a submodule?

It's not even an option, but yes, it is a child of `settings`.
I would expect the same problem to occur for renaming an attribute in `attrsOf str`.
`submodule` is involved, but its use with a `freeformType` makes it similar to the `attrsOf str` case.

> I would prefer just altering the existing `mkRenamedOptionModule` and `mkRemovedOptionModule` implementations

The current behavior does serve as a protection against typos IIUC, so I think all three functions have their own use case to serve.
