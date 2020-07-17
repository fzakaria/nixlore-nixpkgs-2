From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Fri, 17 Jul 2020 16:48:07 +0000
Message-ID: <92152.c660217809@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-660217809
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. I think `--with-examples` isn't necessary, and it's a bit hard to IMO to decide in what "output" to put them.

Fair enough. Not all distros will even want the manual. The package is a lot lighter without the examples, and installed somewhere on the system where you can't modify and play with them they aren't that much use anyway. They make much more sense to have in the release packaging for people that are playing with the source.

>     2. Our community is running a bot that automatically updates packages according to GitHub & GitLab releases, (for packages that are sourced from GitHub).
> ...
> The subtlety here is that this fetches a tarball from the commit referenced as `v${version}` and not the release "tarball" that you post on your releases page. Using this fetch method fails for sile because of:

This is something you (Nix) should fix. There is **tons** of software out there that release source packages for a good reason! SILE‌ is hardly the only one in this situation. You actually *can* build SILE from the Github snapshot archive, but there are several disadvantages. To get it to work, you need to supply the version info:

    echo $version > .tarball-version

Normally for Git clones that would be derived at configure time from git tag information or for source packages it is included in the package. It's impossible for the git zip archive that snapshots a commit to supply this information.

The disadvantage is that there is a lot more building you will have to do. The distribution source package (made using automake's `make dist`) includes some resources pre-compiled: notably relevant to Nix, the manual. You _can_ build the manual, in fact it will happen automatically, but it will connect to the internet and download a bunch of fonts to do so.

That being said the source package file naming is consistent, it should be quite straight forward to make this a regular feature of `fetchFromGitHub()`, all you need is a file name pattern used by the project. In SILE's case it's `sile-$version.tar.xz`.

> ```
> automake: error: cannot open < Makefile-distfiles: No such file or directory
> ```
This is because you didn't run the `./bootstrap.sh` script. If you are trying to compile from a Git clone (or in your case the archive snapshot zip thingy) you need to run this before running configure.

> I wish it was possible for you to change a bit your releases procedure so that pure git sources could be used to build sile.

Again, this is a catch 22 and a big deal for many software projects. Limiting yourself to git snapshots is not a good plan. You _can_ work around this for SILE, but it's not the right solution.

>     1. Although you are not a NixOS user, we could still add you to the maintainers list, and then @r-ryantm should cc you when it opens the PR for the update.

Great, thanks!

>     1. Even with the release tarball you have for 0.10.7, I notice you require automake1.15 while 1.16 is out:

I don't think this is correct, you can use a newer automake. The bits of automake source in the package used to be derived from 1.16 because that's what I was building from, but the new fully automated releases being built on Github Actions have bits from 1.15 because that's what the latest builder image they are running has. But it doesn't actually matter, you can use 1.16 just fine. Depending on how strict your default flags for automake are you make need to run `autoreconf`.
