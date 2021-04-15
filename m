From: "lycheese" <lycheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Thu, 15 Apr 2021 15:48:41 +0000
Message-ID: <119029.c820535926@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-820535926
X-GitHub-Login: lycheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix it on my side.

After confirming that I managed to run it successfully on a new install with the same versions I suspected it had something to do with remaining configuration.

Running `nix-shell --pure -p strace nextcloud-client --run 'strace -fte trace=file nextcloud'` showed that immediately before segfaulting it tried to open a file in an existing directory. After moving the `Nextcloud` folders in `~/.cache`, `~/.config` and `~/.local/share` the nextcloud client started normally.

@Ekleog does moving/deleting those directories work for you as well?

Edit: Corrected nix-shell invocation
