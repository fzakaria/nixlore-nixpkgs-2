From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: use the configured nix package for nixos-install
Date: Mon, 05 Oct 2020 17:27:33 +0000
Message-ID: <99615.c703775454@nixpkgs.nixlore.dev>
In-Reply-To: <99615@nixpkgs.nixlore.dev>
References: <99615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99615#issuecomment-703775454
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we made a conscious decision to use `pkgs.nixUnstable` rather than the configured Nix package.

Unless I'm mistaken (entirely possible), our ISOs don't use `nixUnstable`. This means users would have to create their own ISO in order to install their flakes-based config. By adding `pkgs.nixUnstable` to the PATH, it will always be possible to install a flakes-based machine.
