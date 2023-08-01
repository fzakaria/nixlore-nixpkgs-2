From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 12:47:21 +0000
Message-ID: <245509.c1660244644@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660244644
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new version with only the commits that I think will still be needed. There is still some fix up I have to do to make this work, and I still need to address feedback, which I'll do and test tomorrow.

The changes are:

1. Add `wheel` to propagatedBuildInputs of `pypaBuildHook`, letting us drop all of the commits that only add wheel.
2. Add `--skip-dependency-check` to `pypaBuildHook`, letting us drop the commits that fix up build constraints.

We still need to keep commits that:

1. Add pip as a test dependency, since it is no longer available from the build hook.
2. Fix builds that need patches to be compatible with the new versions of pip or setuptools.
3. Patches that fix malformed pyproject.toml files.
