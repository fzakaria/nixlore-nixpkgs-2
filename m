From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 13:23:40 +0000
Message-ID: <191171.c1250071118@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1250071118
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I stand by my decision to enable `checkMeta` by default, and there is always the option to opt-out in cases where it matters for performance.

That doesn’t make any sense. The overhead comes from every package having to go through the module system type check, which is linear in the amount of `mkDerivation` calls you want to evaluate. So it’s either “enable for every evaluation” or “disable and only enable on CI”.

I’m strictly against flipping the switch before there are not some good benchmarks.
