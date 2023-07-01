From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools buildImage's contents (and config) nukes the prior layer's files for linked directories
Date: Sat, 01 Jul 2023 14:35:20 +0000
Message-ID: <240919.c1615942375@nixpkgs.nixlore.dev>
In-Reply-To: <240919@nixpkgs.nixlore.dev>
References: <240919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240919#issuecomment-1615942375
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `/bin` is a directory, the container runtime would merge the layer correctly, so I would guess that the "customization layer" of `buildLayeredImage` makes `/bin` a symlink which then shadows the lower layers.

You might work around this problem by installing packages manually using `fakeRootCommands`. We should have some standard code that does that for us, and I think that should be based on NixOS modules.

I've previously made an effort in this direction
 - https://github.com/NixOS/nixpkgs/pull/148456

Sometimes I clean up and forward-port a commit or idea from there, but this project really needs more than just me to make some real progress.
