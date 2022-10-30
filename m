From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Sun, 30 Oct 2022 05:07:51 +0000
Message-ID: <194345.c1296112125@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1296112125
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, this PR does exactly what @roberth [said](https://github.com/NixOS/nixpkgs/pull/123943#pullrequestreview-691704204) all uses of `closureInfo` ought to do:

> this functionality must only be used in derivations that produce no references to the original paths; instead incorporating all paths in an image (or similar)

That's what this PR does.  And it is packaged in a way that makes it impossible to *not* do this.

So it does appear as if this is less footgun-prone than `closureInfo`.  Unfortunately it is not really a replacement for `closureInfo`; they don't do the same thing, although there is some overlap in functionality.
