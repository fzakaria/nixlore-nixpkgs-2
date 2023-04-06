From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Thu, 06 Apr 2023 18:14:44 +0000
Message-ID: <224487.c1499443477@nixpkgs.nixlore.dev>
In-Reply-To: <224487@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#issuecomment-1499443477
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first new package I add, so I am still wrapping my head around a lot of concepts))

A few things:
* I have tried specifying `doas` as dependency, and prefixing it to `PATH` in the wrapper. But because `doas` needs a security wrapper, it doesn't work. I can add it as a suffix to `PATH`, but I don't see a point. I am using NixOS, not sure if it is the same for non-NixOS systems.
* Since script requires `awk`, `cat`, `getent`, `getopt`, I added `coreutils`, `gawk`, `glibc`, `util-linux`, and prefixed them to `PATH`. Maybe some of it is excessive.
* Same thing for tests, I added `gnugrep`, for `runCommand` derivation, might be excessive.
* Also, I wrote a NixOS test, since for `doas` to work it requires a security wrapper. It's quite slow compared to other test, and build time.
* Last, I also included `bash` as dependency, since I noticed that patched shebangs seems to correlate with whatever is in `PATH`. May also be excessive.
* I built and tested it with `x86_64-linux`. But set as platform also `aarch64-linux`, `i686-linux`, since that an intersection of what dependencies can support. Can't test on other architectures, but it probably should work there. And if not for platform of dependencies, probably can work on all *nix systems. Not sure how to test and support all platforms.
