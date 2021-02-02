From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets.plugins.{alternative,copyartifacts}: fix evaluation
Date: Tue, 02 Feb 2021 07:47:50 +0000
Message-ID: <109679.c771439248@nixpkgs.nixlore.dev>
In-Reply-To: <109679@nixpkgs.nixlore.dev>
References: <109679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109679#issuecomment-771439248
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need in the list of all packages:
> 
> > beetsPlugins = lib.recurseIntoAttrs beets.plugins;

@grahamc: While it does solve this particular issue, I'd consider this to be a workaround. What would be a reason to re-expose the plugins other than for Hydra or ofborg eval?

Unrelated to that: What about running `nix-instantiate --parse` on all `.nix` files via ofborg? While of course, this wouldn't address full evaluation, but it would address issues like the above.
