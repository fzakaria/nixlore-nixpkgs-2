From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 02:28:13 +0000
Message-ID: <209870.c1411364236@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411364236
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I see no guarantee that GCC 11+ can still be easily patched if it started depending on something else in glibc 2.28+
> 
> GCC does not require on _any_ glibc-specific features.
> 
> Here's the proof: you can build GCC for musl!
> 
> What makes you think that GCC will introduce a new requirement like that, and do so in the midst of the 11.x series?

GCC could of course build against older glibc or non-glibc, provided that it correctly detects that mallinfo2 is not present in our prebuilt glibc. This is not the case with the unpatched GCC for now.
