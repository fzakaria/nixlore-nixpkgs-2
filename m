From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.40 -> 2.41
Date: Fri, 04 Aug 2023 09:47:03 +0000
Message-ID: <246797.c1665336266@nixpkgs.nixlore.dev>
In-Reply-To: <246797@nixpkgs.nixlore.dev>
References: <246797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246797#issuecomment-1665336266
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding this specific PR:

I did build my `system` attribute with it and `ffmpeg` was the only failure. Among cross-compilers `binutils` is broken at least on `mips64` due to a `nixpkgs` downstream patch I'd rather not touch for non-technical reasons. It's clearly not ready for merge and I don't plan to fix it. But it's good enough for my local use.

Regarding large scale changes in general:

My small experience of large-scale changes in `nixpkgs` tells me that if there is a chance of breaking ~100+ packages it's better to provide most of fixes upfront. As otherwise retroactive fixes are burdensome on `staging-next` maintainers if it's more than 2-3 broken packages.

Getting upfront fixes usually require a hydra jobset and follow-up fixes. For 100+ breakages maintainer notifications don't work and sometimes are actively discouraged (which is understandable: being CCed in a PR with 100+ changes when you care about only one is not very productive). And reality is that `nixpkgs` maintainers are not really expected to actively fix their packages until ZHF (twice a year). Fixes are almost always done by someone else.

On top of that my preference for large scale changes is to keep `nixpkgs` in bisectable state (as in, `staging` branch should not introduce known breakages).

In the past I used to provide small incremental fixes into `master` and `staging` for individual packages before a final disrupting change is landed. For example in case of `ncurses` update it was 200-300 changes over the course of a few months. While it works perfectly for me it does not always work for reviewers as people understandably want to see the failure before they accept the fix.

Thus nowadays I opt for providing fixes to upstreams directly and let them trickle naturally into `nixpkgs`. It takes way longer to get there (and not all upstreams are alive). But at least if reduces some load on `nixpkgs` reviewers.

Tl;DR of the above is: no, there is an expectation to do quite a bit of work for large-scale changes in `nixpkgs` one way or another.
