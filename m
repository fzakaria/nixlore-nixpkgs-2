From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Sat, 31 Aug 2024 09:10:14 +0000
Message-ID: <249364.c2322837290@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2322837290
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […]
> > That said, I'm using Linux only occasionally
> 
> Just out of curiosity, looks like you may be primarily on darwin? (guessing -- one of your popular repos appears to be for Hammerspoon). One of my few NixOS machines that uses a graphical desktop is my dual-boot Asahi Macbook, on which I'm primarily running macOS -- reluctance to close down all my open tabs and windows to reboot into NixOS has definitely slowed my participation here.

No worries, we all have to do enough other things in real life; and I can definitely relate wrt the tabs 😆. But yes, I'm primarily on Darwin, using Linux mostly for hobby projects like tinkering with some Raspberry Pies.


> A few things I'll tinker on:
> 
> * Quickly refreshing my memory on the espanso codebase, does `espanso service start --unmanaged` do much more than fork off `espanso daemon`?

I think so after looking into the code. It seems `--unmanaged`[calls `fork_daemon`](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/service/mod.rs#L119-L132) which [forks](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/service/unix.rs#L26-L57) a call to [`spawn_launcher`](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/service/unix.rs#L59-L73) to initiate `espanso launcher`. Then `espanso launcher` eventually (after possibly showing some GUI elements) [calls `daemon::launch_daemon`](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/launcher/mod.rs#L206-L214) which finally initiates [`espanso daemon`](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/launcher/daemon.rs#L29-L42).

> * If not, perhaps running `espanso daemon` directly might avoid the fork and keep the capabilities? […]

I don't think that'll work. `espanso daemon` itself [forks `espanso worker`](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/daemon/mod.rs#L137), which [seems to be the only subcommand requiring the capabilities](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/worker/mod.rs#L52).


> Alternatively, maybe a PR to espanso to drop capabilities post-fork (instead of pre-fork) could be considered?

Hm, this might be difficult. It seems that `espanso` relies quite a bit on the interplay between the different subcommands, and the worker subcommand is called quite late. If I understand right, currently any subcommand except the worker will [drop its capabilities almost immediately](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/main.rs#L552-L557).

Also, it seems actually a valid design choice for an app to rely on file capabilities together with the capabilities in the ambient set to reduce the potential attack area. So even if one could change espanso to avoid it, the problem might surface in other places. It would be good to have some way to deal with it. If not possible in general by `security.wrappers`, then at least with something like the PR's wrapper library (or another, better solution)
