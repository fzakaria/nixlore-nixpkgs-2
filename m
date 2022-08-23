From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 22:29:46 +0000
Message-ID: <183051.c1224954563@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1224954563
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: looks like jax is not a required dependency of etils anyhow?

@samuela correct, but jax is a test dependency of etils: https://github.com/NixOS/nixpkgs/blob/1b74710c69c2ba3b693ebae342a4bfdfd7a0c1e5/pkgs/development/python-modules/etils/default.nix#L75

This is not actually an issue right now as the etils tests are currently disabled (until https://github.com/NixOS/nixpkgs/pull/186690 is merged). I get your point that it seems like this workaround should've been added to etils instead of here. So maybe best to remove the workaround here and instead break the cycle in etils when we enable tests there?

I went ahead and reverted the change that disabled checks and added to `passthru.tests`. (In case it's helpful when reviewing, the unsquashed branch is here: https://github.com/mcwitt/nixpkgs/tree/upgrade-jax)
