From: "occ" <occ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Mon, 08 Jan 2024 01:08:49 +0000
Message-ID: <131353.c1880263391@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-1880263391
X-GitHub-Login: occ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this bug. Enabling auto-launch through `byobu-enable` causes shell to exit immediately after logging in.

It looks like this is caused by the wrapper script generated in: https://github.com/NixOS/nixpkgs/blob/f1ec43484888381b64ae3d0874621103d1d37bb5/pkgs/tools/misc/byobu/default.nix#L51-L53

`byobu-launch` script checks to see if the shell is an interactive shell: https://github.com/dustinkirkland/byobu/blob/69871dedc83f7b0cc3d1504fc1cdb3c0f0a0e6ea/usr/bin/byobu-launch.in#L50-L51

When `byobu-launch` is ran using `exec` in the wrapper script, `$-` doesn't include `i`, causing check to fail (assuming it's a non-interactive session) and exit.

I'm relatively new to Nix, so I don't know how to resolve `BYOBU_PYTHON` and `BYOBU_PATH` variables and call the script directly (instead of exec)
