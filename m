From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.17.1 -> 1.0.0
Date: Sun, 09 Aug 2020 21:01:30 +0000
Message-ID: <94849.c671100538@nixpkgs.nixlore.dev>
In-Reply-To: <94849@nixpkgs.nixlore.dev>
References: <94849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94849#issuecomment-671100538
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ludovicc the final output of `nixpkgs-review` on a macOS 10.14 I tested on is:
```
1 package marked as broken and skipped:
spark

9 packages failed to build:
chronos julia julia_07 julia_11 julia_13 mesos python27Packages.pysvn python37Packages.google_cloud_bigquery python38Packages.google_cloud_bigquery

25 packages built:
arrow-cpp cabal2nix dep2nix git-doc gitFull gitSVN gitAndTools.svn-all-fast-export svn2git nix-prefetch-scripts nix-prefetch-svn nix-update-source perl528Packages.SVNSimple perl530Packages.SVNSimple python37Packages.ibis-framework python37Packages.intake python37Packages.pyarrow python38Packages.intake python38Packages.pyarrow reposurgeon subversion subversionClient subversion_1_10 utf8proc vcstool ydiff
```
The failing packages aren't dependencies of arrow. They rather need to be rebuilt because they are directly or transitively affected by the changes of this PR. My assessments after taking a brief look:
- `google_cloud_bigquery` has some tests failing, probably needs to be updated.
- the julias depend on `arpack` which is broken on darwin. That seems to be an independent issue.
- `mesos` requires `protobuf` but that is missing from the inputs -> seems unrelated.
- Not really sure why `chronos` is being built, probably needs a fix to fetch from `https`.
- `subversion` and related packages are built because of the change to `utf8proc`. `pysvn` exits because it can't find `g++`, I don't think this change is responsible.
`
