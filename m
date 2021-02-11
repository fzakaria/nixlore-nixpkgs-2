From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 14:09:18 +0000
Message-ID: <112647.c777485037@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777485037
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it should break my build entirely.
> To not break backwards-compatibility, tho, I would argue that a warning for now,
and as soon as the next nixos release is made, this should be turned into a hard
error.

I think the issue is that this can only be detected at run time, because the previously used ids are *state* in `/etc/passwd` and `/var/lib/nixos/*` respectively. So the build can not fail depending on this information.
At best it could fail when switching to the configuration (or on boot).
