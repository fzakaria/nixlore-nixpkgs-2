From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `home-manager` NixOS module's `sharedModules` stopped supplying `pkgs` argument
Date: Tue, 12 Oct 2021 10:27:59 +0000
Message-ID: <140879.c940878954@nixpkgs.nixlore.dev>
In-Reply-To: <140879@nixpkgs.nixlore.dev>
References: <140879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140879#issuecomment-940878954
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, the problem is this: https://github.com/nix-community/home-manager/blob/0b47ded208a6ed24f40b9d62379d04fe8dc4f63e/nixos/default.nix#L84

The type should probably be `listOf hmModule` instead. `types.anything` was never intended as a type for arbitrary modules.
