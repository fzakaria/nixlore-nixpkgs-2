From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-02
Date: Wed, 07 Jun 2023 12:26:11 +0000
Message-ID: <235556.c1580713312@nixpkgs.nixlore.dev>
In-Reply-To: <235556@nixpkgs.nixlore.dev>
References: <235556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235556#issuecomment-1580713312
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not or should not be cross-compiling, as the build, host, and target platforms are all the same. Nixpkgs is imported with `localSystem` and `crossSystem`, but as far as I can tell that shouldn't change any behavior because the default value for `crossSystem` is `localSystem`: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/default.nix#L22-L25

I will note that I use a very thin wrapper around `nixpkgs.lib.nixosSystem` and `import nixpkgs`.
https://github.com/spikespaz/dotfiles/blob/8859b869bd6370e172ecf5e64b08d0057fb96237/lib/builders.nix#L79
https://github.com/spikespaz/dotfiles/blob/8859b869bd6370e172ecf5e64b08d0057fb96237/hosts/default.nix
