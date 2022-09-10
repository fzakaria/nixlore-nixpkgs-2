From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop files created by Chromium should point to wrapper
Date: Sat, 10 Sep 2022 13:19:44 +0000
Message-ID: <138572.c1242727277@nixpkgs.nixlore.dev>
In-Reply-To: <138572@nixpkgs.nixlore.dev>
References: <138572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138572#issuecomment-1242727277
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not exactly a NixOS caused issue. As chrome creates the shortcut wherever the binary is currently installed, and there is no nice way (other than patching chrome) to solve this. While discussion of patching chromium to always point to relative chrome i cant say much about.

To get this working today, you need to edit each desktop file manually from `Exec=/nix/store/.../chromium ...` to its relative name `Exec=chromium ...`. and use `#!/usr/bin/env xdg-open` at the top of the file. While this adds a minor security issue due to executable being relative and not absolute, it seems like the simplest solution for now.

There is also this flake that will run a service in the background to do this editing automatically for you: https://github.com/luis-hebendanz/nixos-chrome-pwa

Hope this helps! :D
