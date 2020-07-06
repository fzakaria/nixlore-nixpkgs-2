From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Mon, 06 Jul 2020 15:50:56 +0000
Message-ID: <92229.c654319643@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#issuecomment-654319643
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against wrapping `fish`'s `PATH`. What if a user has a great aversion to coreutils for whatever reason, but is happy with busybox? They'd then have to either overlay `fish`, or suck it up. I'm sure there are other situations where one would not want coreutils on their `PATH`. There was a time when I wanted to just wrap `fish` with every package it references, but that then taints the user's environment with binaries they might not want or need (not to mention having a super long `PATH` that could one day reach `PATH_MAX`). It's inelegant.

Even if we add `coreutils` to the `fish` module's package list, what about people on non-NixOS who don't have access to NixOS modules? We can't enforce this this way.

The current situation of `fish` isn't ideal, but wrapping is not the solution. My plan is to, someday in the future, hack up a bash script similar to what you have above that generates a patch that can be run through `substituteAll`, which would allow us to remove all of the nasty `sed`ing. Maybe a first step would be doing this by hand, and attempting to script it later.
