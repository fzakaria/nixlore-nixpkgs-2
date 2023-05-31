From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tailscale module doesn't load TUN kernel module
Date: Wed, 31 May 2023 21:17:39 +0000
Message-ID: <235098.c1570970090@nixpkgs.nixlore.dev>
In-Reply-To: <235098@nixpkgs.nixlore.dev>
References: <235098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235098#issuecomment-1570970090
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm putting together fixes for this, but I need some diagnostics from y'all.

~~@raphaelr: do you see `dns: dbus connection error: dial unix /var/run/dbus/system_bus_socket: connect: no such file or directory` in your tailscaled logs? It's using the wrong DBus socket path by default, but somehow none of our other services across the tree need it manually specified? We don't set an environment variable or anything...~~ Never mind.

Everyone: what initrd do you use (systemd, or scripted (the default))?
