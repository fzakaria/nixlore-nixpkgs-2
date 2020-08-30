From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Sun, 30 Aug 2020 20:41:41 +0000
Message-ID: <95194.c683468174@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-683468174
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @worldofpeace are you sure? my installer iso built from unstable does not have it by default, and I only see it scoped to `nixos-rebuild` in `tools.nix`
> 
> Ooh, I thought you meant for the wrapped PATH for `nixos-install`, but actually you mean as a utility available in nixos by default. I think that's excessive, and we certainly wouldn't want to undo the wrapping for the tools as that would make them non-hermetic. So I would consider adding `jq` out of scope for this particular change as `jq` isn't really a necessary utility outside of these programs that need them.

No, I have meant `nixos-install` in the first place then I have misunderstood you :)
Anyway, this PR does not add `jq` in the path for `nixos-install` and it isn't already there. What am I missing?
It is set for `nixos-rebuild` in https://github.com/ju1m/nixpkgs/blob/nixos-install/nixos/modules/installer/tools/tools.nix#L34
but is not for `nixos-install` at https://github.com/ju1m/nixpkgs/blob/nixos-install/nixos/modules/installer/tools/tools.nix#L23

Sorry I have meant to put the links in the first comment but somehow missed it.
Also see the commit that introduced it for `nixos-install` I thought that this PR should mirror that change too.
