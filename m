From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Thu, 16 Nov 2023 11:13:40 +0000
Message-ID: <254405.c1814241273@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1814241273
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't like that this further increases the entropy around what `nixpkgs` is.
Specifically
- it is not equal to `pkgs` used in NixOS, because of `nixpkgs.{overlays,config,buildPlatform}`.
- it is not equal to the global `nixpkgs` registry entry, so it doesn't behave like `nixpkgs` on non-NixOS

It reinforces `NIX_PATH`, which I believe we should try to move away from.
