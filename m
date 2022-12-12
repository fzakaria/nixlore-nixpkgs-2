From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.5.8 -> 12.0.3
Date: Mon, 12 Dec 2022 01:39:56 +0000
Message-ID: <205463.c1345749870@nixpkgs.nixlore.dev>
In-Reply-To: <205463@nixpkgs.nixlore.dev>
References: <205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1345749870
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a key in `about:config` is not updated: for example `network.proxy.socks` is set to `file:///run/user/1000/Tor-29/socks.socket`, then I restart TBB, the key still has the same value, but now the socket file doesn't exist any more and I have to manually enter `file:///run/user/1000/Tor-30/socks.socket`. Then everything works fine.

Can anyone confirm this behaviour?

This issue on Gentoo might be related: https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/41519
