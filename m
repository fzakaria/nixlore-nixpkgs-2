From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Mon, 06 Mar 2023 13:05:28 +0000
Message-ID: <219750.c1456097807@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1456097807
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to avoid ambiguities,  did you set `network.proxy.socks` to `file:///run/user/1000/Tor/socks.socket` (with **socks.socket** file name part)?

TBB is still working fine for me with the workaround.

> nothing under /run is persistently saved between boots.

Likewise for me, `/run/user/1000` is a tmpfs.

Have you modified (and forgotten about it) your torrc, e.g. to use a different control port/mechanism?
What is your XDG_SESSION_TYPE? The person on [discourse](https://discourse.nixos.org/t/tor-browser-crash/25799) uses wayland (with sway). I currently still use x11 (with i3) and haven't tested it with wayland.
