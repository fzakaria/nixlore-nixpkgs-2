From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Fri, 15 Sep 2023 17:56:27 +0000
Message-ID: <253876.c1721646219@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1721646219
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, I signed up to maintain sudo, not sudo-rs.

Nobody is asking you to maintain sudo-rs?

The current situation is that there is no documented maintainer for *the `sudo` module* (as opposed to the drv you maintain), nor anyone committing to it on a semi-regular basis.  I only tagged you because it seemed sensible to check in first.


> Tying together the NixOS implementations and tests for sudo and sudo-rs means that maintainers for both need to care about both. That's currently not the case, at least from my side. To me, this is just extra complexity you're pushing onto me in the future.

I would point out that the only “complexity” in the tests is:
- move environment-related tests into a separate “machine” ;
- adding a *reliable* workaround for PTY-related bugs in the NixOS test driver (**not** sudo-rs)

If it makes you happier, I'll happily copy the test file instead.  That means any testing effort I put into `sudo-rs` will not benefit your derivation, but if that's what you want it's fine by me.


> If sudo-rs was properly compatible with what it claims to be replacing, maybe that would be a different story. As it is, it's not, and it shows in the size of the diff here.

I... honestly don't follow the logic here?  The bulk of the diff is:
- adding new options to control behavior previously hard-coded in the `sudo` module;
- refactoring large chunks of said module;
- release notes documenting said changes.
