From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 17:37:48 +0000
Message-ID: <112647.c777666713@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777666713
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11-02-2021 09:27:05, Michael Weiss wrote:
> Forcing everyone to manually assign all UIDs and GIDs sounds like a bad idea
> to me 

AFAIK, _some_ services have predefined UIDs/GIDs (see
nixos/modules/misc/ids.nix).

For example, redis was removed in 453e15ec9127, tho - and of course the commit
message does leave me clueless why this was happening:

> nixos/redis: remove static uid/gid assignment
> all files are chowned on startup

That's why I CC'd Jörg with this mail as well, maybe they can explain?

If most services would have a UID/GID configured, and all that have none fail
without the user assigning one, that would result in a bit of effort on the
users side, but of course with a lot better security considering discussed
issue, am I right?

Or am I missing the relevant point here?
