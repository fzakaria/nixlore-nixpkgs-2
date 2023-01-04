From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: throw from ghcjs.cc.outputs rather than ghcjs.cc
Date: Wed, 04 Jan 2023 21:13:30 +0000
Message-ID: <208993.c1371425746@nixpkgs.nixlore.dev>
In-Reply-To: <208993@nixpkgs.nixlore.dev>
References: <208993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208993#issuecomment-1371425746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might still be a good idea, but note both of you that I made a `stdenv.hasCC` which can be used to guard accesses to e.g. `stdenv.cc.isClang`.

Yeah, I used that in an earlier revision of this PR, but it really uglifies the caller because (for some reason I didn't track down) `stdenv` is sometimes missing the `hasCC` attribute.  I think only cross-compiling `stdenv`s have that attribute.  So callers need to do `(stdenv.hasCC or true) && stdenv.cc.isGNU`.

And of course, callers have to remember to do that.  Which I'm sure they won't, unless they are using ghcjs.

So I went looking for a more automatic way to accomplish the goal and came up with this.
