From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Thu, 07 Jul 2022 22:44:46 +0000
Message-ID: <178171.c1178331429@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1178331429
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I found the problem. `nixos-rebuild` doesn't appear to use the nix-daemon so it was using a different ulimit. Building with nix-build worked. This explains why it worked in nixpkgs-review and why it doesn't build for nixos-rebuild and on hydra. (Other than apparently hydra did bump their limit).
