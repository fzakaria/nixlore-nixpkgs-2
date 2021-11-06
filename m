From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Sat, 06 Nov 2021 00:22:22 +0000
Message-ID: <144811.c962290744@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-962290744
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be a bug with nix
`nix build path:$HOME/.nixpkgs#hello --json --no-link` and `nix build ~/.nixpkgs#hello --json --no-link` are giving different results

this line is causing the issue: https://github.com/NixOS/nixpkgs/blob/ea8596e4de61b1d97227569f1b8da89bd8ddde8c/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L224

similarly, `nix eval ~/.nixpkgs#lib.version` works, but `nix eval path:$HOME/.nixpkgs#lib.version`
this is probably the most minimal example I can think of
