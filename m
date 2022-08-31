From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update misleading checkPhase
Date: Wed, 31 Aug 2022 18:21:36 +0000
Message-ID: <188522.c1233269055@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522#issuecomment-1233269055
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is an issue with the naive `installCheckPhase` which would be something like
```
...
export HOME=$(mktemp -d)
export _R_CHECK_FORCE_SUGGESTS_=0
$rCommand CMD check $installCheckFlags --no-manual --no-build-vignettes .
...
```

namely that `R CMD check` builds and installs the package a second time (unless --no-install is specified, in which case it also doesn't run the tests).  Adding a nonempty `buildPhase` of `R CMD BUILD` wouldn't help as apparently this just creates a source bundle.  The impact on build times could be investigated but is probably unacceptable, and using the `R CMD check` build for the actual installation would produce a very strange situation where enabling tests would disable the `installPhase` (or alternately we were to merge the tests into the installPhase by having doCheck control the --no-install flag).  This probably leaves various options such as (i) using `devtools::test` instead of `R CMD check` although this might produce more breakages since it's presumably a less common mode of testing; or (ii) inlining parts of the `R CMD check` code into our own R script (according to @cfhammill it iterates over and runs R files in `test/` and also compares the outputs to any `.save` files it finds).  (Apparently a PR to modify `R CMD check` would be extremely unlikely to be adopted, although I suppose we could patch it.) I'm a bit uncertain as to how we should proceed.
