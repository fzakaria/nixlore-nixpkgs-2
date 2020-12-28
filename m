From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build linux-headers on armv6l
Date: Mon, 28 Dec 2020 07:02:38 +0000
Message-ID: <107386.c751605874@nixpkgs.nixlore.dev>
In-Reply-To: <107386@nixpkgs.nixlore.dev>
References: <107386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107386#issuecomment-751605874
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's an armv6l vs. armv7l thing: `nix-build . --arg system '"armv7l-linux"' -A stdenv.__bootPackages.linuxHeaders` fails in the same way.

There's a possibility that the issue is that I'm trying to build on a Pi 4, which is actually a 64-bit machine, with a 64-bit kernel. To test this, I copied the linux-headers closure, and all of its deps, to a Pi 0 W (which is actually armv6l), and got the same bug. It is still possible that the issue arises due to the Pi 4 miscompiling one of the dependences. I'm doing a full build on the Pi 0 to rule this out, but of course that could take a while.
