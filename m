From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Thu, 23 Feb 2023 08:45:15 +0000
Message-ID: <217568.c1441385669@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1441385669
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we enable parallel installs by default you would not need to do even that. Which sounds like a nice decrease in maintenance burden.

That'd mean building things in the install phase and that just seems wrong to me.

> I don't think we have any signal today that we will lose by enabling install parallelism.

The signal is time and parallelism.

When refactoring ffmpeg, I mistakenly stopped building the general all target and only noticed because it was taking forever building ffmpeg on only one core despite `enableParallelBuilding`.

I wasn't building *anything* in the buildPhase there. I wouldn't have noticed that if the installPhase *built* the package in parallel.

> Why is already used `config.enableParallelInstallingByDefault` not enough? If the package can handle build parallelism there should be a high chance of handling install parallelism at least in most cases.

Ah, didn't notice it was guarded behind `enableParallelBuilding`. That looks sane to me.

> I don't see a big difference in those.

Not a big difference in what? Time?

I'm mostly concerned about weighing this PR's merit in the time improvements in regular builds rather than broken ones as the broken ones should be fixed rather than worked around.

> To unmask the issue would require a PR that causes `cc-wrapper` (and compilers for other languages) to fail during the `installPhase`, and add a `allowCompilationDuringInstallPhase` flag for the cases where upstream deliberately does things like running perl scripts during `make install`. Then we would have a _real_ check for the issue.

That sounds great.
