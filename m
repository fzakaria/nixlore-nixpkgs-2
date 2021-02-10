From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Wed, 10 Feb 2021 18:01:12 +0000
Message-ID: <112647.c776901215@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-776901215
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I wonder if we should make explicitely specifying wether a user is system or normal mandatory (by not providing a default value to the option).

I don't know what the actual way is to make it less error-prone, but I would
have expected that either the new user failed on deployment because the UID was
already used, or the system service configuration failing on first install
because I didn't tell it which UID to use.

Either way would be fine for me, but silently working in the deployment and then
breaking at runtime is an issue.


On 10-02-2021 09:54:38, Michael Weiss wrote:
> > NixOS rolls a dice on system service user IDs.
> 
> IIRC I once heard that they're assigned incrementally and tracked via
> `/var/lib/nixos/{uid,gid}-map` but I've never looked into that myself.

Rolling dice vs. assigning incrementally - doesn't matter, it collided and that
shouldn't have happened.
