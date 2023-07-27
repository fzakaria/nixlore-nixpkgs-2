From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Thu, 27 Jul 2023 18:58:36 +0000
Message-ID: <245440.c1654251735@nixpkgs.nixlore.dev>
In-Reply-To: <245440@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#issuecomment-1654251735
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry I forgot to pay attention the label. Here's [a Hydra failure](https://hydra.nixos.org/build/229359940) for reference, also fails on `x86_64-linux`. After some quick error searching it looks like [this commit](https://github.com/sdispater/tomlkit/commit/9cf42c61d473fc3fd63b1b5827f4335fb0748f71) in tomlkit introduced that error, and it's only included in 0.11.8, not 0.11.7. I can confirm that only upgrading to 0.11.7 fixes the pylint build.
