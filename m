From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Mon, 19 Dec 2022 22:01:58 +0000
Message-ID: <206630.c1358463449@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1358463449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try looking at systemd journal before the “Starting Portal service (GNOME implementation)...” line? Hopefully, there will be some hint about what is starting it.

In my case `journalctl -xab` reveals that it is started by D-Bus activation requested by `xdg-desktop-portal`, which itself is requested by GNOME Software (as per `comm`)
