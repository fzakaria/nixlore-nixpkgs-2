From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sat, 02 Apr 2022 17:04:36 +0000
Message-ID: <166784.c1086678948@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086678948
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > there are old related problems (overriding cuda at the user site and forgetting to override cudnn) which we need to address, but don't need to address in this PR
> 
> It might be an idea to use `passthru`. For example, having `cudnn` in the `passthru` of `cudatoolkit` and add `cudatoolkit` to the `passthru` of packages using it. Another option is to make a `cudaPackages` set for each cuda version that contains `cudnn` and others and add that in the `passthru` of the `cudatoolkit` package. Similar to what we do with say Python.

On the topic of a cudaPackages package set, check out the proposal here: https://github.com/NixOS/nixpkgs/issues/163704

Re passthru: I think that's absolutely the way to go for the time being. This PR is already rather beefy, so I'd prefer to accomplish that separately, but I totally agree that we ought to do so.
