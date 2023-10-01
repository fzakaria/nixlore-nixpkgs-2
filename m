From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sun, 01 Oct 2023 17:36:04 +0000
Message-ID: <199705.c1742148260@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1742148260
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What would be the use case? I could see it as a migration step, but the new group setup is already gated behind stateVersion, so I'm not sure what it'd accomplish.
> 
> Otherwise we might need more stateVersion checks in places where new groups are used which don't exist on old stateVersion systems which would be annoying.

Are you proposing to move "users" to `extraGroups` and keep it there forever? Because if not forever, then there will be one more stateVersion bump and migration step eventually that will be just as annoying as the one you're trying to avoid in the first place, right?

I'm all for having deprecation periods and smooth upgrades, but it's not clear to me how having the "users" group in extraGroups helps with that, since it's already behind a stateVersion bump. Perhaps some concrete example?

Btw, if this PR is merged as-is, and you bump stateVersion, and you still would like to have "users" in extraGroups, that's relatively easy to do in a local config. It's possible to do the reverse (remove "users" from extraGroups), but I'd definitely prefer to add config rather than remove.
