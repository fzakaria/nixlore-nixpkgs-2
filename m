From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix flake check fails when pkgs.pre-commit is a dependency
Date: Fri, 27 May 2022 09:03:38 +0000
Message-ID: <174847.c1139426029@nixpkgs.nixlore.dev>
In-Reply-To: <174847@nixpkgs.nixlore.dev>
References: <174847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174847#issuecomment-1139426029
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens because the flake exports an i686 shell too due to `defaultSystems`. See `nix eval .#devShells.i686-linux.default`.

I think it is intended behaviour for `check` to check if every output (in every arch) evaluates.
