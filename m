From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networkd: update options
Date: Wed, 15 Jul 2020 08:20:24 +0000
Message-ID: <91960.c658621753@nixpkgs.nixlore.dev>
In-Reply-To: <91960@nixpkgs.nixlore.dev>
References: <91960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91960#issuecomment-658621753
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried reviewing this, but it's really hard to do.
>
> [e9d13d3](https://github.com/NixOS/nixpkgs/commit/e9d13d37515cde47ec24410ca19866e68e5a7bd5) added some commented-out checks due to Nix' <= 2.2 integer size, and [70407f0](https://github.com/NixOS/nixpkgs/commit/70407f09da97a4a4a79d1927c7074ca317f37d7f) commented them back in. Could this be squashed together, so we only add the checks in a single commit?

As much as I could try, each of these 2 commits do one logical thing and one thing only, as described by the commit messages

- [e9d13d3](https://github.com/NixOS/nixpkgs/commit/e9d13d37515cde47ec24410ca19866e68e5a7bd5): update options for systemd 245. That commit synchronizes the code with the man page of networkd and, for homogeneity with the rest of the code, keeps avoiding the use of `assertRange` with 64bits integers.
- [70407f0](https://github.com/NixOS/nixpkgs/commit/70407f09da97a4a4a79d1927c7074ca317f37d7f): use assertRange with 64bits integers. This commit takes into account this [comment](https://github.com/NixOS/nixpkgs/pull/91960#discussion_r451749852). Perhaps it would better fit as a separate PR after this one would have been merged. Since the PR is about cleaning up the networkd module, I included this commit here.

I apologize if my commit messages were not clear enough.

> Also, [e9d13d3](https://github.com/NixOS/nixpkgs/commit/e9d13d37515cde47ec24410ca19866e68e5a7bd5) does a bit too much at once. For example, it removes `OriginalName`. Is this intended?

Again, that commit synchronizes the code with the man page of networkd. The best way to review that I would suggest is to read the man page. For the specifics of `OriginalName`, refer to `man systemd.link`. I also try to double check by contacting the author [here](https://github.com/NixOS/nixpkgs/issues/91761#issuecomment-651240864), without success. However, you kind of confirmed it yourself [here](https://github.com/NixOS/nixpkgs/issues/91761#issuecomment-652253671). To facilitate our work, let's discuss specific code issues/questions with the review feature of Github.

> Could you revise the commits, and make it these changes easier to review? Maybe something like this also deserves a separate commit.

I do not think it is beneficial because the commit does one clear logical thing. If you disagree, please describe what you mean by "these changes" because, as you may have noted, this is not the only thing I removed in this commit [e9d13d3](https://github.com/NixOS/nixpkgs/commit/e9d13d37515cde47ec24410ca19866e68e5a7bd5).

> Thanks again for your patience! I'll try to react quicker on further updates.

Thank you as well for reviewing this.
