From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd cannot update its config
Date: Mon, 28 Feb 2022 04:08:42 +0000
Message-ID: <158497.c1053864801@nixpkgs.nixlore.dev>
In-Reply-To: <158497@nixpkgs.nixlore.dev>
References: <158497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158497#issuecomment-1053864801
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also makes it currently impossible to use the `lvfs-testing` remote because the `lvfs-testing.conf` file linked from the nix store has `Enabled = false`. The CLI can't write to this file and there's no config to change it. Personally, I would just like to have a nixos option that let's me specify which remotes I want to enable.

Either that or the `remotes.d` folder in etc could be mutable but the rest of fwupd config be read-only? I think other programs just have an explicit state folder that the program will setup if empty. For example, iwd has `/etc/iwd` which is immutable but also `/var/lib/iwd` for things like network config that's mutable at runtime.
