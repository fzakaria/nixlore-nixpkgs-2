From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: 1.12.1 -> 1.13.0
Date: Tue, 29 Nov 2022 05:55:41 +0000
Message-ID: <202769.c1330118665@nixpkgs.nixlore.dev>
In-Reply-To: <202769@nixpkgs.nixlore.dev>
References: <202769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202769#issuecomment-1330118665
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running a full `nixpkgs-review` including CUDA stuff which will take a bit.

It has noticed that `functorch` is now subsumed into the main `pytorch` package and no longer builds: https://github.com/pytorch/functorch/releases/tag/v1.13.0 . I have tested that I can build an environment with just `pytorch` and that `import functorch` succeeds. But I haven't tested any functionality.

I propose simply removing it from nixpkgs and adding a throw to the [aliases file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-aliases.nix) to say that it is no longer needed. Maybe functorch's maintainer @samuela can weigh in.
