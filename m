From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 10 Oct 2023 22:27:47 +0000
Message-ID: <251527.r1669178587@nixpkgs.nixlore.dev>
In-Reply-To: <251527@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#pullrequestreview-1669178587
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I plan on sending a few separate patches with improvements to the package, for example:
* wasi-libc should be custom built (instead of copying the existing version), because we use different build flags.
* I think it's possible to remove the clang include directory workaround, but I'll need to investigate it some more.
* There are a number of small patches that I should just apply to TinyGo so that this deriviation can become a lot smaller (and therefore easier to update to a new version in the future).
* TinyGo is a cross compiler by default, it should not use host header files. But right now it doesn't appear able to cross compile to MacOS, which I find odd. Looks like it somehow still uses host header files.

In any case, the TinyGo side looks good. I can't vouch for the Nix side though, that's not what I'm familiar with.

Reviewed-by: aykevl <aykevl@users.noreply.github.com>
