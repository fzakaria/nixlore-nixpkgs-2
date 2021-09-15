From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway-borders
Date: Wed, 15 Sep 2021 11:44:04 +0000
Message-ID: <134334.c919945310@nixpkgs.nixlore.dev>
In-Reply-To: <134334@nixpkgs.nixlore.dev>
References: <134334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134334#issuecomment-919945310
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue I see with using sway-borders instead of the official sway package is that the [module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/sway.nix) for sway is hard-coded to use the default sway package; maybe the easiest way would be to add a `package` option, like the corresponding home-manager module does. You wouldn't even need a separate package, you could just override the `src` of the existing one, as the compilation process is the same for sway-borders (similar to how one uses the ibhagwan picom fork).

I'll try to do it ASAP and add a pull request here if successful.

EDIT: In the meantime, you may be able to make do with this strategy: https://github.com/NixOS/nixpkgs/issues/55366

EDIT 2: the method above fails with a Meson error: `meson.build:1:0: ERROR: Meson version is 0.57.1 but project requires >=0.58.1`
