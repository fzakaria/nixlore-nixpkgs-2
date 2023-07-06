From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: 1.26.14 -> 2.0.3
Date: Thu, 06 Jul 2023 07:14:04 +0000
Message-ID: <241825.c1623116024@nixpkgs.nixlore.dev>
In-Reply-To: <241825@nixpkgs.nixlore.dev>
References: <241825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241825#issuecomment-1623116024
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good resource for understanding the `staging` workflow: https://nixos.org/manual/nixpkgs/stable/#submitting-changes-commit-policy.

> Breaking other packages: Are packages that tightly coupled? Meaning is that a problem for the other packages to eventually fix? Or would need to be part of a PR to make sure to fix the hundreds of other things that don't haven't updated their constraints to urllib3<3 -- any pointers for reading here?

From my observation, it's unfortunately very common for upper bound constraints to exist on `urllib3`. A saving grace is that many of the rebuilds needed probably depend on `urllib3` transitively, so perhaps fewer packages need fixing.

I like to think we're all on the same team pushing changes to balance keeping packages working with other goals (such as fixing bugs, closing security issues, etc.). So we have to do due diligence to not break many packages without a seriously compelling reason.

---

Onto the PR itself, thank you putting it up! I've been slowly working on the side on it too, so I'd be interested in combining efforts to get this done.

To start with, here are 3 PRs that will be needed to minimize breakages:

- [x] https://github.com/NixOS/nixpkgs/pull/240785
- [x] https://github.com/NixOS/nixpkgs/pull/240796
- [x] https://github.com/NixOS/nixpkgs/pull/241075

Where I need help the most currently is testing `botocore` (and, relatedly, `awscli2`) with the new version. It is unfortunately not ready upstream (see https://github.com/boto/botocore/issues/2926), but they need to take into account cloud (e.g. AWS) infrastructure, whereas we might be able to do this faster in `nixpkgs` since we carry all newer versions of OpenSSL.
