From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 09 Jan 2023 13:18:31 +0000
Message-ID: <209870.c1375614919@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1375614919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds suspiciously familiar: https://trofi.github.io/posts/275-nixpkgs-bootstrap-deep-dive.html

Yeah, I think we both stumbled across the mallinfo2 workaround, although having to do something like that is not a good sign.  The *real* fix is your 2c035953971d08121a3a6b3ec368e65f75c6d623 from this PR:

- https://github.com/NixOS/nixpkgs/pull/209054

That PR was the missing piece to this whole puzzle.  ~I had added the mallinfo2 patch before cherry-picking that, but after cherry-picking the mallinfo2 patch is no longer necessary, so I was able to drop it.~ Edit: nevermind, the mallinfo2 patch wasn't needed on powerpc because apparently it doesn't have mallinfo2.  And my `revert-mallinfo2.patch` patch hack doesn't work on `x86_64` anyways.  [@trofi's solution](https://trofi.github.io/posts/275-nixpkgs-bootstrap-deep-dive.html#cb32) appears to be the correct one.

Thank you for such a detailed writeup in that blog post.  I will read it (and a couple of your other comments I haven't yet replied to) in the morning; I need to sleep first.
