From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Fri, 27 May 2022 18:40:13 +0000
Message-ID: <174804.c1139932268@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1139932268
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wonder how much extra Hydra load and disk space the regular python nixpkgs development workflow adds though. I'd wager a whole lot more.

A lot. But we get a properly tested package set.

> How does this delay security updates exactly?

Say a security update of dataclasses-serialization is released. The maintainer of dmarc-metrics-exporter takes a few days to update the version of dataclasses-serialization in poetry.lock (if they even hear about the security update). The Nixpkgs maintainer takes a few days to update dmarc-metrics-exporter.
It gets even worse with more indirection and packages needlessly pinning their dependencies' versions.

I think it's much better to ignore pins and properly test instead so that updates reach all reverse dependencies as soon as the Nixpkgs maintainer or @r-ryantm notices.



> I would argue that this is already not happening and therefore a moot argument.

I agree.


> But I think the biggest argument in favour of keeping such approaches around is developer time and correctness. With these types of overrides https://github.com/NixOS/nixpkgs/pull/174804/files#diff-33ee5643df27fb56c964dcde0e3b5a50ce360c14eaae09efa1c9f62e9247a7fcR24-R28 you're sacrificing correctness in a very hacky and questionable manner.

That particular override is "endorsed" by upstream: https://github.com/jgosmann/bite-parser/blob/main/pyproject.toml#L12

But in general I think that for the reasons above ignoring pins and running as many tests as possible is the better choice. Why else would you use a distro and not just `pip install` directly?
