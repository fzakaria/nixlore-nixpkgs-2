From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Wed, 27 Jan 2021 10:55:45 +0000
Message-ID: <106759.c768204496@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-768204496
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I doubt #108571 is the cause.
> https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=0d9793e82a19bcef10ef7d73a26cd44b7ad30753;hp=1d49bede4d8a5448067e8579b14fedf437e75aee

With reverted https://github.com/NixOS/nixpkgs/commit/9a4e098cc43fccdb0d5fb301f4274d1ef13b34ab it builds on `aarch64` so it's definitely is the cause.

**EDIT**: after proper testing I have found that reverting https://github.com/NixOS/nixpkgs/commit/9a4e098cc43fccdb0d5fb301f4274d1ef13b34ab does not actually fix anything. 
The next possible cause on the [list](https://hydra.nixos.org/api/scmdiff?branch=&rev1=03a818a6f8b86f66bf0264b5cf25eb08c852e1e2&type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev2=d6db98c8df0f2040ad06bfe877dae4e502c53f68) is https://github.com/NixOS/nixpkgs/commit/306aefd9fc015c32dfcfcffcc301f362fb996201 (https://github.com/NixOS/nixpkgs/pull/108453).

**EDIT2**: Looks like https://github.com/NixOS/nixpkgs/commit/306aefd9fc015c32dfcfcffcc301f362fb996201 is the real culprit.
