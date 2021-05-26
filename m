From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Wed, 26 May 2021 07:29:29 +0000
Message-ID: <124401.c848537000@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-848537000
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/protocols` is runtime configuration data, just like `/etc/resolv.conf` or `/etc/nsswitch.conf` or `/etc/hosts`. You don't want to rebuild the entire system just to change `protocols`. Now, in practice nobody ever changes `/etc/protocols` so we could get away with hard-coding it, but it would be a bit fishy. The same applies to `/etc/services` BTW.
