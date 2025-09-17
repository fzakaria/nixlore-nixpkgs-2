From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Wed, 17 Sep 2025 16:39:23 +0000
Message-ID: <121694.c3303788153@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-3303788153
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First up: I'm not really experienced in all this AppArmor stuff. So please correct me if I'm wrong.

Adding a new AppArmor profile that explicitly allows unprivileged user namespaces for binaries in the nix store is a bad idea, as anyone with user access to the machine can build arbitrary nix derivations that can then match the path in the AppArmor profile...
