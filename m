From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix phase name typos in 5 packages' runHook invocations
Date: Wed, 31 May 2023 02:39:08 +0000
Message-ID: <233854.c1569412863@nixpkgs.nixlore.dev>
In-Reply-To: <233854@nixpkgs.nixlore.dev>
References: <233854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233854#issuecomment-1569412863
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invoking `runHook` on a thing that doesn't exist is an allowed no-op.  Often there's not a `preFoo` and `postFoo` for every phase Foo, and this is fine.

I think in all of these cases, the author intended to do the normal ["When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall"](https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases), _in case_ they were defined.  No builds failed because no essential behavior (probably not any behavior) was in any of the missed-due-to-typo hooks.

This PR prevents future surprises if any of those hooks are defined for these packages in future (or out-of-tree), and stops spread of these misspellings before people copy/paste them as examples when setting up new packages.
