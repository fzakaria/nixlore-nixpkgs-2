From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Thu, 03 Aug 2023 03:39:04 +0000
Message-ID: <245509.c1663245199@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1663245199
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reviews. I have addressed all of the feedback so far, and it's now ready to be tested on Hydra. Callouts:

1. I have renamed the new `mk-python2-derivation.nix` to `python2/mk-python-derivation.nix` for better organization. I see some other opportunities potentially to improve some infrastructure for Python 3 in the future that still requires keeping around artifacts for Python 2.

2. I added a commit to no longer propagate `wheel` from `pythonRelaxDepsHook`. It's being propagated in `pypaBuildHook` for now already and might be removed in the future, and I don't want this hook to complicate that.

3. The hint to test cross compilation was a great one. Now that I switched `pypaBuildHook` to use the `pyproject-build` CLI, it needs to be built using `python.pythonForBuild`. For consistency, I also used `installer` from pythonForBuild too even though that isn't strictly necessary.

4. I think it is a good idea to start extracting out some of the follow up commits into their own PRs to make this one easier to review if they don't strictly depend on this one. I'm going to start doing that so we have the option. (Some of them can just be merged into master and picked up when rebasing.)
