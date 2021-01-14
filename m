From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-20.09 got force push?
Date: Thu, 14 Jan 2021 18:26:36 +0000
Message-ID: <109384.c760385140@nixpkgs.nixlore.dev>
In-Reply-To: <109384@nixpkgs.nixlore.dev>
References: <109384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109384#issuecomment-760385140
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this happened here: https://github.com/NixOS/nixpkgs/pull/107699
Relevant IRC logs: https://logs.nix.samueldr.com/nixos/2021-01-14#4470627;

Can we block PRs to `nixos-*` branches to avoid such accidents (which can happen very easily) in the future?
IIRC GitHub does at least allow restricting push access to certain branches (patterns can be used, e.g. `nixos-*`) and that should hopefully also prevent the accidental merging of PRs via the web UI. We could then restrict the push access for  `nixos-*` to @NixOS/channel-updaters (i.e. @nixos-channel-bot).
**Edit:** From the IRC logs it looks like everything is already configured correctly but apparently it doesn't work for org admins.

(And an ofborg warning would be helpful as well. IRC: "OfBorg should probably scream when somebody tries to PR into nixos-*")

cc @NixOS/infra
