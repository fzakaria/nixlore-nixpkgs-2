From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override systemd user units in NixOS
Date: Fri, 14 May 2021 17:31:16 +0000
Message-ID: <122870.c841394854@nixpkgs.nixlore.dev>
In-Reply-To: <122870@nixpkgs.nixlore.dev>
References: <122870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122870#issuecomment-841394854
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I opened this, I thought upstream user units were automatically added to `/etc/systemd/user`, but I found that I needed to explicitly include upstream units from packages with `systemd.packages = [ pkgs.replay-sorcery ];`

Still with that change, upstream units don't get linked into `/etc/systemd/user` because with the [move-systemd-user.sh](https://github.com/NixOS/nixpkgs/pull/97801/files#diff-0abb1634daac482c1a6d7451a8d3b2489dd09dbfa189935f4487a19c991df67d) setup hook introduced in #97801, they're moved from `lib/systemd/user` into `share/systemd/user`.

The script that generates `/etc/systemd/user` expects the unit to be located in `etc/systemd/user` or `lib/systemd/user`: https://github.com/NixOS/nixpkgs/blob/65d6153aec85c8cb46023f0a7248628f423ca4ee/nixos/modules/system/boot/systemd-lib.nix#L158-L177

and it will generate the `override.conf` file when it detects an upstream unit exists with the same name: https://github.com/NixOS/nixpkgs/blob/65d6153aec85c8cb46023f0a7248628f423ca4ee/nixos/modules/system/boot/systemd-lib.nix#L179-L200
