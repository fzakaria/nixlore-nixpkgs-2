From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle needs to be rewritten for flakes
Date: Mon, 01 Jul 2024 15:45:40 +0000
Message-ID: <171054.c2200497991@nixpkgs.nixlore.dev>
In-Reply-To: <171054@nixpkgs.nixlore.dev>
References: <171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171054#issuecomment-2200497991
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, there's a NixOS module provided by the above repo (https://github.com/nix-community/nix-index-database), so you can "fix" command-not-found by simply including that module in your NixOS flake following these instructions: https://github.com/nix-community/nix-index-database#usage-in-nixos

The module automatically turns off `programs.command-not-found.enable` and turns on `programs.nix-index.enable` with a wrapper to use the downloaded db instead of a locally generated one in `~/.cache` like `programs.nix-index.enable` would usually do.
