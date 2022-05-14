From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pydy: fix build
Date: Sat, 14 May 2022 11:20:15 +0000
Message-ID: <172948.c1126694075@nixpkgs.nixlore.dev>
In-Reply-To: <172948@nixpkgs.nixlore.dev>
References: <172948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172948#issuecomment-1126694075
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you can use pypi classifiers to gauge whether a package shouldn't work with a particular python version. Authors are really not good at maintaining those classifiers and they often more reflect how recently the author remembered about their existence.

Disabling packages on modern python versions will only have the effect of pushing users to old (and unmaintained in nixpkgs!) python versions. As for whether the package works on newer python versions, this is partly why we have tests enabled. If the tests pass, we're usually happy to say the package "works" (hey, it's a stronger guarantee users get than when they do a pip install).

On the subject of tests, it's best to leave a comment describing _why_ we're disabling certain tests, otherwise it looks like we're just disabling all tests that fail, which rather defeats the point of having tests...
