From: "ChrisPattison" <ChrisPattison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Thu, 11 Aug 2022 05:11:14 +0000
Message-ID: <185879.c1211558645@nixpkgs.nixlore.dev>
In-Reply-To: <185879@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#issuecomment-1211558645
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to get pytest to parallelize the tests. Using `nix-shell --pure --cores 4` and setting `enableParallelBuilding = true` for good measure (should this be set anyway?) the tests seemed to be run in serial despite xdist being listed as a plugin for pytest:
```bash
============================= test session starts ==============================
platform darwin -- Python 3.9.10, pytest-6.2.5, py-1.11.0, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.9-galois-0.0.32.drv-0/source, configfile: setup.cfg, testpaths: tests
plugins: xdist-2.5.0, forked-1.4.0
collected 7323 items
```
Any thoughts? As an aside, this doesn't seem to be documented anywhere
