From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 21 Dec 2020 12:34:13 +0000
Message-ID: <100655.c748951566@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-748951566
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently on vacation, taking a much-needed break from Steam. I haven't forgotten about NixOS, and there are several changes in the pipeline that could help - but resources are limited, so please be patient.

> is there way for you all to publish what libraries and library versions you expect to be present in the bwrapped namespace? And then allow for a way to disable containerization and inherit from the environment?

Not in a way that's supportable in the long term. A large part of the purpose of this work is to make the runtime environment for each game be something that is under the control of Valve and the game vendor, and can be changed in a game update without having to go round all the major and minor distributions doing coordination (that's not something that can scale, because there are so many games and so many distributions). We need to get away from the idea that there is a single environment that will be used by both the Steam client and every game, because if we do that, it will never be safe to update it to something newer with ABI or behaviour changes, and we'll be stuck in 2012 forever.

*Right now*, the only non-experimental container runtime environment is `soldier`, which is basically Debian 10, but has some libraries backported from newer versions, specially patched to work better in a container environment, or both. However, we want newer native Linux games or newer Proton versions to be able to run on newer runtimes, without coordination with distributions - hence pressure-vessel, which decouples the runtime versions from the host OS versions. If we can make `soldier` work on NixOS, then future runtimes should *also* work on NixOS, without additional work from either us or NixOS. There's already a CI job building a `sniper` runtime internally, provisionally based on Debian 11 (which hasn't even been released yet!), just to make sure that we still can - I can confidently predict that we will eventually want some native Linux games to depend on `sniper`, or on something else newer than `soldier`.

It looks as though NixOS is replicating the `scout` `LD_LIBRARY_PATH` Steam Runtime from first principles, similar to Arch Linux's "native Steam Runtime" (which is an ongoing support burden for both Valve and Arch Linux, and Valve specifically does not support it or recommend its use). Yes, in principle NixOS could repeat this process for `soldier`, and then again for `sniper`, and then again for `medic` or `pyro` or whatever we release after that, but please don't: this is absolutely not something we can provide support for, and it is not something that can scale. We need to be able to make changes to the runtime environment - some of which will be non-ABI-compatible! - without having every distribution's reinvention of the Steam Runtime regress and need distribution-specific fixes.
