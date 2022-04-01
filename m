From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Fri, 01 Apr 2022 17:31:40 +0000
Message-ID: <166601.c1086165752@nixpkgs.nixlore.dev>
In-Reply-To: <166601@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#issuecomment-1086165752
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Add support for supplying arbitrary string configuration to the `[storage]` section for Tahoe-LAFS nodes.
> 
> Is there a compelling reason to do this instead of making the entire file configurable as nix attributes -> ini as mentioned?

The primary reason I see is a process reason.  Changing the whole configuration over will necessarily be a larger change.  It will involve dealing with more existing special-cased configuration items, require more testing, and take longer to develop.

Since this is a self-contained incremental improvement, I would usually prefer to have it merged before moving on to further work.  Apart from delivering the value to users more quickly, this also means that I can find out all of the things I did wrong with this small change before I go and repeat them over and over in the larger change - and then have to fix them all.

If nixpkgs would prefer to take one large change re-working all of the configuration generation code at once, I can do that but I would still like feedback on this smaller change so I know the right way to expand it into the larger one.

Thanks!
