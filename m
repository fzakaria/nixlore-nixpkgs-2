From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback regarding igraph package
Date: Thu, 31 Mar 2022 18:33:36 +0000
Message-ID: <166573.c1084961692@nixpkgs.nixlore.dev>
In-Reply-To: <166573@nixpkgs.nixlore.dev>
References: <166573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166573#issuecomment-1084961692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the feedback!

> It seems that you are simply grabbing a certain commit from GitHub. The recommended way is to use the release tarballs instead

I actually prefer building docs and parsers from source for e.g. supply chain security reasons.
Since we supply all build-time dependencies, there should be no real difference between our compiled binary and one compiled from a release tarball. Or do you see a problem?

> making it unnecessary to build the documentation locally (it's slow)

I don't mind the longer build time since we have a binary cache.

> However, please do make sure that the version written to IGRAPH_VERSION is correct.

This shouldn't be a problem since we set the variable to exactly what the tag is called.



> After [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/igraph/default.nix#L77) you may want to add `IGRAPH_USE_INTERNAL_PLFIT=ON`. Since igraph 0.9.6, it is possible to use an external plfit, however, Nix does not currently contain this package.

I'll add plfit to Nixpkgs in the coming days.



> You may want to make an explicit decision about whether to build with OpenMP and set `IGRAPH_OPENMP_SUPPORT` accordingly. The default is `AUTO` as the clang that comes with Xcode does not support OpenMP.

Seems like we don't have an optimal solution for that yet: https://github.com/NixOS/nixpkgs/issues/79818
I'll unconditionally enable OpenMP anyway.
