From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: get system type from pkgs instance
Date: Mon, 01 Aug 2022 13:11:18 +0000
Message-ID: <182983.c1201183263@nixpkgs.nixlore.dev>
In-Reply-To: <182983@nixpkgs.nixlore.dev>
References: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983#issuecomment-1201183263
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm making `system` parameter optional more generally here https://github.com/NixOS/nixpkgs/pull/177012, so that `nixos-generate-config`-based configs don't have to specify anything either. Another benefit is the consistency of doing everything within the module system rather than "before" it. Similarly, we could start to remove the `nixosSystem` `pkgs` parameter, so that it can also be specified as part of the config rather than as custom non-module logic.
tl;dr I think this logic should be moved to the `pkgsModule`.

We'll also want to set the new `nixpkgs.hostPlatform` and `nixpkgs.buildPlatform` options in that module.

EDIT: it's merged now, because Infinisil was lightning fast to do the final review.
