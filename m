From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 18:38:27 +0000
Message-ID: <245509.c1660879382@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660879382
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing this! It's because the latest commit I pushed added wheel to pypaBuildHook but forgot to exclude it when building wheel itself. I'm going to fix this.

This aside, I'm running into a separate problem and can use some advice on how to proceed. I added `--skip-dependency-check` when running build in the hope that it will reduce the number of packages that need build dependency patches, but to my surprise it broke `setuptools` own build.

I tracked it down to https://github.com/pypa/setuptools/issues/2586, which suggests running the `egg_info` command before building it with a PEP 517 backend, but why does it pass without `--skip-dependency-check`? I suspect it's because setuptools [calls egg_info internally](https://github.com/pypa/setuptools/blob/80e60c3bdd5aa57f32560e5b0d946d0c07c71ac2/setuptools/build_meta.py#L316) when it is queried for its build dependencies.

> I think we want to a dedicated jobset for python-bootstrap in that scenario, so we can continue using python-updates in parallel. WDYT?

I was initially thinking to reuse `python-updates` during a calm period (maybe now?) and do a "release" of it when these changes (in whichever form we decide) are validated, and pick up any dependency updates we want to do along the way.

From my observation, there are only a small handful of failure conditions, all which can be worked around by patching. Even with the aggressive approach of dropping wheel and keeping the new build validations, I was able to build and fix about 600 or so issues locally in three days. I have loads of time right now, so with some help committing, reviewing, and scheduling jobs, I ambitiously think this validation could be done in two weeks (especially if we take a less aggressive approach in this iteration).
