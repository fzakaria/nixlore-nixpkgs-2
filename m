From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: fix build failure due to failing tests
Date: Sat, 20 Aug 2022 13:53:50 +0000
Message-ID: <187315.c1221319036@nixpkgs.nixlore.dev>
In-Reply-To: <187315@nixpkgs.nixlore.dev>
References: <187315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187315#issuecomment-1221319036
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:bulb: Aha!

I think i found the answer... and maybe also an reproducibility-issue when using `pytest-xdist` with nix.
[pytest-xdist](https://pytest-xdist.readthedocs.io/en/latest/index.html) distributes test execution randomly over multiple CPU cores when invoked with the `-n auto` flag. In my case this leads to running tests on 8 cores, in Hydra's case on only 2. As i found out in the issues-section of pytest-xdist there are some issues with tests involving randomization, because test results of different cores might be compared, which sometimes leads to failures.
