From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slack does not work with kernelPackages set to linuxPackages_latest_hardened
Date: Sat, 23 Jul 2022 16:11:15 +0000
Message-ID: <91973.c1193148900@nixpkgs.nixlore.dev>
In-Reply-To: <91973@nixpkgs.nixlore.dev>
References: <91973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91973#issuecomment-1193148900
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this for now.

Nix strips setuid bits from any binary installed to the Store, so you need to patch the software to use a suid stub installed *outside* the Store (setuid wrappers in NixOS, for example).

I believe chromium will make use of unprivileged user namespaces instead of setuid stubs, if possible.  It may be that your host disables unprivileged user namespaces and that the software falls back to suid stub, which then fails because it is located in the Store (and hence lacks the requisite bits).
