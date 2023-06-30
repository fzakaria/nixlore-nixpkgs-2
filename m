From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Fri, 30 Jun 2023 13:45:46 +0000
Message-ID: <240183.r1507120301@nixpkgs.nixlore.dev>
In-Reply-To: <240183@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#pullrequestreview-1507120301
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following two errors have been fixed
1. gsl was not linked at compile time.
2. pytest was adding extra paths to the search path at runtime.

Regarding 2, there is a [specification](https://docs.pytest.org/en/7.1.x/explanation/pythonpath.html#invoking-pytest-versus-python-m-pytest) that the current directory is added to the head of sys.path when using pytestCheckHook, which internally calls `python -m pytest`.
In most cases, this is not a problem.
In this case, however, it was a problem.
The compiled shared object (_msprime) exists in `$out/${python.sitePackages}`, but not in the current directory used by checkPhase.
I think the above error occurs because the module in the current directory where _msprime does not exist is called as msprime.
