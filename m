From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.21.1ubuntu2.1 -> 1.21.21ubuntu1
Date: Thu, 17 Nov 2022 17:36:02 +0000
Message-ID: <198859.c1318979090@nixpkgs.nixlore.dev>
In-Reply-To: <198859@nixpkgs.nixlore.dev>
References: <198859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198859#issuecomment-1318979090
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a problem with `dpkg` on darwin, it tries to use system `tar` (and `grep`, maybe something else) and fails with `tar: Option --warning=no-timestamp is not supported`. Could you please wrap it to use proper `tar` from nixpkgs?

Hey, I looked briefly at this, but it wasn't obvious how to proceed with it. Adding gnutar as a buildInput didn't seem to result in the `configurePhase` finding it, nor does it exist in `dpkg.h` so adding to the existing replacements doesn't do anything. The main usage of `tar` I can find in the source is here:

https://salsa.debian.org/dpkg-team/dpkg/-/blob/1.21.9/src/deb/extract.c#L319-320

And that looks like it should be parameterizable, but I can't figure out how to do that. Should I just wrap the executable and set the PATH at runtime instead?
