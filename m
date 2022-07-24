From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Sun, 24 Jul 2022 15:34:18 +0000
Message-ID: <176303.c1193341529@nixpkgs.nixlore.dev>
In-Reply-To: <176303@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#issuecomment-1193341529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also [https://github.com/pop-os/launcher/blob/master/plugins/src/terminal/mod.rs#L127](https://github.com/pop-os/launcher/blob/master/plugins/src/terminal/mod.rs?rgh-link-date=2022-07-23T18%3A18%3A15Z#L127) which assumes either `/usr/bin/x-terminal-emulator` or `/usr/bin/gnome-terminal` exists. These are absolute paths so I'm not sure what the best approach is here.

We don't create a ``x-terminal-emulator`` symlink on NixOS. If we don't always want to depend on gnome terminal than we could just remove the absolute part.

> I had left `fd` and `libqalculate` out and figured people could them to their PATH if they used those plugins. I'm not opposed to adding these to the closure if that's preferred though.

Either we point those paths directly to the binaries or wrap the exectuable to add them to PATH.
