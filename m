From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Mon, 29 Aug 2022 02:58:20 +0000
Message-ID: <175125.c1229692308@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1229692308
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also happens with `builtins.fromJSON` -- after applying the above patch to fix the TOML issue, I can't install from an ISO built on `master` because of `matrix-appservice-irc`. 😕

Is removing the context the way to go here? If so, I can add something similar for `matrix-appservice-irc` (and any other packages that do [something similar to it](https://github.com/NixOS/nixpkgs/blob/ab0f52080fd0d50babb45aae14f605ffdb096e62/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix#L8-L9).
