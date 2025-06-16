From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Mon, 16 Jun 2025 01:08:26 +0000
Message-ID: <144811.c2974838048@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-2974838048
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is back. I just helped someone fix it again. Confirmed the user in question is on a recently-updated `nixos-unstable`, and ran `sudo nixos-rebuild switch --flake /path/to/flake#hostname`. Notably they did not prefix the flake url with `path:`. My guess is this is related to the switch to `nixos-rebuild-ng` putting a `path:` (or something else with a `:`) in there somehow.

Also, I believe I've isolated a simple test case for the underlying issue in nix itself: NixOS/nix#13367
