From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Introduce types.unconditional
Date: Fri, 16 Dec 2022 00:14:26 +0000
Message-ID: <160491.c1353923352@nixpkgs.nixlore.dev>
In-Reply-To: <160491@nixpkgs.nixlore.dev>
References: <160491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160491#issuecomment-1353923352
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's get this in while we wait for [NixOS/nix#4090](https://github.com/NixOS/nix/issues/4090)? I think this is a welcome simplification with no downsides.

That proposed change only allows access to attributes on the right hand side of `//` (or whatever can be translated into `//`s), and will still require evaluation of left hand sides when the attr is missing on the right. Crucially it will still force evaluation of all the attribute names when the selected attribute is missing, which is a problem because it elevates an easy to debug error (missing attribute) to a difficult error (infinite recursion, aka "uninformative" module system trace deluge).
In case a self-reference is optional, `unconditional` is the only solution, because it allows `self.xyz or null` to actually return a `null` instead of an infinite recursion.

(EDIT) haven't tested
