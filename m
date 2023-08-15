From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy change: pushing to protected branches is now blocked
Date: Tue, 15 Aug 2023 12:03:50 +0000
Message-ID: <249117.c1678818968@nixpkgs.nixlore.dev>
In-Reply-To: <249117@nixpkgs.nixlore.dev>
References: <249117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249117#issuecomment-1678818968
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meh. I don't oppose this policy, but I don't like how this decision sidesteps the RFC process.
> Does this imply proposals can be tacitly approved if they don't get enough attention? It doesn't seem right.

@rnhmjoj I know it looks a bit like we pulled a Flake again, but:
- The change does not have any long-lasting API or user implications, it can be reverted at any point without problems
- The change has a very low negative impact, [only ~0.05%](https://github.com/tweag/rfcs/blob/no-direct-pushes/rfcs/0156-no-direct-pushes.md#direct-pushes-listing) of commits were direct pushes
- Meanwhile, the change has a _significant_ positive impact, especially for security

Considering this, I don't think it's necessary to have an RFC for this, because it _should_ be an uncontroversial change, and indeed, we haven't seen any _good_ reason in [the RFC](https://github.com/NixOS/rfcs/pull/156) to not do this.

But also a big argument is that going through an RFC for something so minor distracts people from more important problems to fix. Not having to maintain this RFC for months frees up time for me to e.g. focus on implementing accepted NixOS/rfcs#140, which is considerably more impactful.
