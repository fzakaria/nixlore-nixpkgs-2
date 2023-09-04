From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Mon, 04 Sep 2023 11:38:04 +0000
Message-ID: <245394.c1705116629@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1705116629
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success reports follow.

First of all, the fix of the `paste` issue was trivial and, after building the API server and setting its unit file up, everything works fine.

The patch to the `image.nix` expression for building NixOS builder images has been revised and re-proposed upstream as patch number [44014](https://lists.sr.ht/~sircmpwn/sr.ht-dev/patches/44014). Awaiting further feedback or application.

As for `builds` itself, after having:
- massaged the `/images` directory into better shape
- wrapped the `control` script
- exposed `/bin` to the chrooted worker
- exposed a Docker socket to such worker
- patched `control` to follow symlinks when mounting volumes

I finally succeeded in running the NixOS image. Great success!

Still a problem remains for `build`, though: for some reason, the API daemon is incapable of retrieving logs. All its requests to `/query/log/<build-id>/log` are met with a 502 response. I suspect a simple misconfiguration of Nginx, but I am not familiar with webservers, so it may take some time do debug.

All (temporary) fixes that I applied can be found at [my Nixpkgs fork](https://git.entropic.network/~nessdoor/nixpkgs/tree/pkgs/sourcehut).

I have yet to decide which service to test next, but probably `todo`, as it would be a nice companion for my branch of temporary Sourcehut-on-NixOS patchwork.

I will write a checklist with all we've tested and with all we are yet to test, so that people may come over and help out without going through my walls of text.
