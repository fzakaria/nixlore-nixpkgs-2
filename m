From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Sun, 21 Nov 2021 22:22:48 +0000
Message-ID: <146815.c974908173@nixpkgs.nixlore.dev>
In-Reply-To: <146815@nixpkgs.nixlore.dev>
References: <146815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815#issuecomment-974908173
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`generateUnits` could go into an abstract module that reads `config.units` and some internal options for the other parameters.

`config.systemd` and `config.systemd.user` will have to become submodules for that to work, but I don't know if that's feasible.
Currently though, adding a submodule can be disruptive to other modules if they declare _options_ in that part of the tree, see #146882. Might not be a problem, but I'm not sure.

It's probably best to wait for that issue to be resolved first. It seems that such a refactoring would make some of the rewiring in this PR obsolete, but this PR does not make the that change any harder, so there's no need to block this.
