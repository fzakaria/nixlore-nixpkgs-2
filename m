From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: init at unstable-2023-05-17
Date: Thu, 18 May 2023 17:15:27 +0000
Message-ID: <232471.r1433111928@nixpkgs.nixlore.dev>
In-Reply-To: <232471@nixpkgs.nixlore.dev>
References: <232471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232471#pullrequestreview-1433111928
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As of right now, I've found that the core buck2 codebase also *rejects* any non-sanctioned compiler, during compile time; see the following `build.rs` file: https://github.com/facebook/buck2/blob/c038ed271cca720bee43374e0c3883c59a625728/app/buck2_core/build.rs#L14-L55

I'm afraid going against the grain here by patching this out seems to clearly go against the explicit wishes of the dev team, and I don't think that's a place we want to be; so for now I'm going to tag this PR as being on hold and requiring changes.

I'll look into adding a package to the upstream flake instead as a short term mitigation for flake users, at least. I have also opened an issue to track using the stable rust compiler, which will alleviate these issues upstream; see facebook/buck2#265
