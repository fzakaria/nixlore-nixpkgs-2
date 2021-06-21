From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Mon, 21 Jun 2021 15:00:54 +0000
Message-ID: <118340.c865105069@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-865105069
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @afontaine if hjson and milc were packaged for Nixpkgs, it would be useful?

I think they [already](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/milc/default.nix) [are](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/hjson/default.nix)?

I was able to look into things a bit more.

At some point, a kind soul refactored the `qmk_firmware`'s `shell.nix` file to use `poetry2nix`, and I was able to update it locally  and get things working using the included [`bin/qmk`](https://github.com/qmk/qmk_firmware/blob/master/bin/qmk) script

_However_, it looks like that script has been deprecated and that we will need the `qmk` binary add here at some point moving forward.

Fortunately, all this poetry updating _almost_ got the `qmk` cli working! The only trouble is that it couldn't detect the fact that `pyusb` was available. I'm not a python person, so I'm not entirely sure what the issue is. It does seem as though keeping the `qmk` cli reasonably up-to-date might be essential to having it work smoothly with the `qmk_firmware`... maybe the answer here is to remove `qmk` from nixpkgs and instead package it in `qmk_firmware`? It might be easier to keep them in sync there.
