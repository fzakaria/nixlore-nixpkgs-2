From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: enable enableUnifiedCgroupHierarchy
Date: Sat, 05 Mar 2022 08:33:26 +0000
Message-ID: <134365.c1059721338@nixpkgs.nixlore.dev>
In-Reply-To: <134365@nixpkgs.nixlore.dev>
References: <134365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134365#issuecomment-1059721338
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for letting this stall out so hard. We definitely should be switching to cgroupsv2 for k3s too.

That said, this PR as it is fails tests (i.e. rebasing this on master + running `nix-build -A nixosTests.k3s-single-node-docker` fails).

I'll make a followup PR which passes that test, and adds a release note. that seems like the right path forward to me.

> As of today cgroupsv2 is required by default. Can anyone take a look at this PR?

I'm curious, is this failing more than the check-config script? Since the nixos tests (exercising the containerd + docker runtimes with `enableUnifiedCgroupHierarchy = false`), I assumed that still mostly worked?
If our tests are missing something important, that'd be good to know!
