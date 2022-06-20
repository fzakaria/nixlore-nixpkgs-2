From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest: allow tests to customize partition layout
Date: Mon, 20 Jun 2022 16:42:16 +0000
Message-ID: <177963.c1160657333@nixpkgs.nixlore.dev>
In-Reply-To: <177963@nixpkgs.nixlore.dev>
References: <177963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177963#issuecomment-1160657333
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> right?

NixOS is rather vulnerable to spacebar heating. We can't be sure, but it seems so.



> Could we perhaps check if the user has explicitly set `virtualisation.fileSystems."/"` (or `/boot`, `/nix`, etc.) and then use that value instead?

Not really feasible. We only get to access the final value.

Maybe we need to add a flag that can disable the default definitions. Explicit and minimal magic.



> And it also shouldn't cause problems with production configurations since those use `fileSystems` instead.

Seems so. Also in case of `build-vms`, users should be specifying their vm-only options in `vmVariant` anyway, and `nixosTest` configs are never production.
