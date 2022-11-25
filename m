From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Fri, 25 Nov 2022 20:26:43 +0000
Message-ID: <201798.c1327867834@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1327867834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically looks good to me, assuming we're all on board with the Rust and Python stuff going on here. I could make one or two minor nits but it isn't worth it honestly.

As someone who has its sleeves really deep into nixpkgs python ecosystem the merged solution here is not acceptable from the view of python packages. If something is broken from the python side because of the non standard vendoring here then you are most likely out of luck and need to solve it yourself. 

> I'm not an expert in the Python dependency management world and haven't fully explored choices like poetry and others. If there is a format to declare the dependencies (requirements.txt?) more formally, I think we can support that.

nixpkgs supports setup.py/setuptools, requirements.txt, pyproject, flit, hatchling and probably some more. Anything would be better for us than directly downloading things from pypi and vendoring them.

> @pbar1 The dependencies are the same for all platforms. The zip used on Windows is an optimization since reading too many small files are slower on Windows' filesystem. On other platforms, we use `site-packages/` or just provide the dependencies as plain files for the dependencies. That said, they are mainly just `IPython` dependencies for the `debugshell` command, and `toml` for EdenFS on Windows support. So if they are missing most commands might still run. The documentation site has a few references to the `debugshell` command though, since it could be useful for developers to explore internals.

We do not have support for python on windows out of the box or target that, so nothing to worry about yet. Most of python build systems support making dependencies platform specific.

---

If you need this package a week after its release and are fine with using such workarounds, then having the nix file out of tree would be a better solution than having major compromises. I am not happy that this got merged at this stage.
