From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improved submodule `name` passing
Date: Fri, 01 Nov 2024 13:24:03 +0000
Message-ID: <97378.c2451867531@nixpkgs.nixlore.dev>
In-Reply-To: <97378@nixpkgs.nixlore.dev>
References: <97378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-2451867531
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Granted, this does not work for directly nested `attrsOf (attrsOf submodule)` but that's a code smell anyway

Since we have `attrTag` now, the same problem applies there, but `attrsOf (attrTag ts)` is not a code smell.

I do think we should use the lexical scope for this, so that we don't need to invent an ad hoc naming system for these "name" variables.
Concretely this means something like `attrsWith { itemType = name: submodule { options.foo = mkOption { default = name; }; }; } `
- See https://github.com/NixOS/nixpkgs/issues/351888
