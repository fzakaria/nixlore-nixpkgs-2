From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Fri, 20 Jan 2023 13:29:07 +0000
Message-ID: <202526.c1398391968@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1398391968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We lack a good set of benchmarks. :)

The problem with benchmarks is, that they do not represent real world and any benchmark that uses multi step instructions from the last 15 years will show a significant difference. Based on our test selection this will either bring the performance boost of the century or not change anything at all.

> It would be nice, if people could try the different settings for their own workloads.

Not possible without a complete rebuild. replaceRuntimeDependencies is also not an option because it forces hydra to build packages at evaluation time.

> There is still a bit of 10+ years hardware in service that would be affected.

We are talking about 15+ years. Nehalem is from 2008.

> We can't keep making all binaries for both. It would be way too expensive, in comparison to the advantages.

Yes, we would waste a lot of compute and storage on that. I think it is feasible to build unstable-small or only stdenv to make using older versions less painful though.

> my idea is comparing gcc-built -v2 and llvm-built -v2. But I don't have resources to do that :(

That is out of scope of this PR and won't solve the problems we are discussing. Many programs for linux expect gcc and llvm has subtle differences that would require manual fixing.

---


NixOS is a fast moving distro, especially compared to LTS enterprise Distros like Ubuntu, Suse or RedHat. If they can bump the default architecture, then we can do it, too.
