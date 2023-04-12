From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 12 Apr 2023 18:11:22 +0000
Message-ID: <225513.c1505718805@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1505718805
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last question, is there a reason you don't set-default `JULIA_DEPOT_PATH` to `$HOME/.julia`

I think that's a good idea! Let me try doing that (with an overridable option to disable it).

> Do you see any problem in using `julia-bin` instead of `julia`?

Not off the top of my head @sbh69840. It would be great if you could figure out what's happening with `multiprocessing` on macOS.

> the julia internal package manager is completely broken in juliaWithPkgs even when setting `JULIA_DEPOT_PATH`

Hmm, that's sort of the goal of `juliaWithPackages`, no? To make a static package environment. FWIW I just tried adding a new package to an environment and it worked fine for me, as long as I first activated a local project first. Otherwise it will try to write to the `Project.toml` in the Nix store.
