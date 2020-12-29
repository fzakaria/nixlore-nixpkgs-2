From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 16:02:59 +0000
Message-ID: <107768.c752136442@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-752136442
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We address a related issue in our Alpine Linux test setup by [installing a canary package](https://github.com/scop/bash-completion/blob/31140530c4395b80f9925e5d5c007efd31e9ab08/install-packages.sh#L11) in the test root. I wonder if NixOS has anything besides systemd that could be used to trick it to work, e.g. legacy init scripts in `/etc/init.d` in any package?

The build environment is minimal. Only explicitly mentioned dependencies will be available. However, we could make a NixOS test which will spin up a complete VM, and can run the tests with systemd or any other service; but this will not be ran as part of the build, but rather after.

The tests just need to verify that it works, doesn't need to be as thorough as upstream's testing which likely includes regression and other extensive testing.



> @jonringer Oh, "extraPostFetch" is neat! I don't think we are running any of the tests as part of the build at the moment.
> For now: What do you think is better:
> 
>     1. Just rm'ing the whole tests directory via extraPostFetch

I would only delete what is necessary. Tests are still valuable.

>     2. Doing what the PR currently does (taking a checksum of the tarball and letting it extract in whatever way it feels like)

I don't think this is an option for mac + hashing.
