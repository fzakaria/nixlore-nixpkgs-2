From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 18:01:37 +0000
Message-ID: <192639.c1256516323@nixpkgs.nixlore.dev>
In-Reply-To: <192639@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#issuecomment-1256516323
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also verified that it will work with `bazel = bazel_4`, which I'll need for an version update (that I'll send out after this bazel test improvement is in).

One thing I noticed that should be changed is to run the tests _first_, followed by the the build.

Reason: People might run tests with `bazelTestFlags` as `-c dbg`, while they run build with `bazelBuildFlags` as `-c opt`. If tests are run last, then they will populate `bazel-out/...` with binaries build from with binaries with test flags. And these are then the ones used in the install phase.

I tried that with
```
bazelTestFlags = [ "-c dbg"];
bazelBuildFlags = [ "-c opt"]
```
... even though the build flags are optimized, the size of the installed binaries in `result/bin/` is very large and it turns out they are indeed debug binaries.

So unlike other environments, it is probably desirable with bazel to run **test first**, followed by the **build** phase **second** (or at least right before the install phase).
