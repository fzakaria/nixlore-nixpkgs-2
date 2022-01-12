From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Wed, 12 Jan 2022 11:30:15 +0000
Message-ID: <140774.c1010945841@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1010945841
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * there should be a library that tries to locate that library relative to the executable on platforms that support this (e.g. in the build tree structure that cabal produces)

I don’t think this is an actually viable solution to be honest. Bazel does something similar with their `runfiles` libraries, which means they have to implement the same library for every single language  (just [search the bazel repo for `runfiles`](https://github.com/bazelbuild/bazel/find/master).

*And* they don’t have the problem of having different file setups (which would break Haskell’s neck since every distro can make arbitrary choices and heuristics suck!
