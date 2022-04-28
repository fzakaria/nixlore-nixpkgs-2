From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 10:02:08 +0000
Message-ID: <170346.c1112002133@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#issuecomment-1112002133
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > so you wouldn't want to arbitrary change the versions.
> 
> We still do it from time to time but way less often.
> 
> I would entirely skip setup.py. Its just to problematic. For now I would ignore setup.cfg and test this more and battle test it.

This seems like a fair idea. I was actually gravitating to implement only the `requirements.txt` for this PR and leave for others PR to implement the remaining cases. I will go and migrate a few more packages them.

I still want to eventually get a shot in `setup.py` though since it is by far the most common usage of this pattern. I saw this project on PyPi that could help us: https://pypi.org/project/parsesetup/.

But yeah, I think it is fair to say if we want to use it it is probably better to package it in another PR, specially because it seems to depend on Docker by default because it acts like a sandbox. It isn't required though, so we probably can package a minimal version to be used here in nixpkgs (Docker sandbox doesn't matter at all because we have the Nix sandbox already).
