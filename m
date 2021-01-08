From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages.*: Disable various checkPhases with zero tests run, libgda: Fix building with newest mysql, vtk_{7,8}: Fix compiling
Date: Fri, 08 Jan 2021 21:51:08 +0000
Message-ID: <108799.c757014624@nixpkgs.nixlore.dev>
In-Reply-To: <108799@nixpkgs.nixlore.dev>
References: <108799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108799#issuecomment-757014624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if there are no tests at this point in time, I don't think the `checkPhase` should be disabled. If upstream ever adds tests, we now have to remove the `doCheck = false;` line, rather than just bumping the version (and maybe disabling certain tests that don't work).

It is a maintainers duty to keep up with this. Also most of the time we would need to add ``pytestCheckHook`` anyway because ``python setup.py test`` is going away and planned to be disabled by default in the future because many pythonApplications who do not have any tests also execute it.

Also a maintainers duty is it to check if all dependencies are still required and the package works correctly. Also python is the only place where we execute those tests by default which most of the time do not reveal bugs in our packaging but code bugs. If we are doing pythomImportsCheck everywhere it is enough for the simpler packages. Complicated things like tensorflow or pandas require tests.

> It takes an extra bit of time to figure out it has no tests and just move on to the next phase. Maybe it's just me, but I don't think the disabling of the checkPhase is necessary or desired.

I didn't come up with it but jonringer and I think he knows what he is doing. If we update something I don't want to deal with failing tests which where not there before.
