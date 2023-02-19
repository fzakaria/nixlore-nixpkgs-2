From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.5.8 -> 12.0.3
Date: Sun, 19 Feb 2023 18:52:13 +0000
Message-ID: <205463.c1436064480@nixpkgs.nixlore.dev>
In-Reply-To: <205463@nixpkgs.nixlore.dev>
References: <205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1436064480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a short investigation of this and concluded the following:

- the socket directory in /run/user/1000/Tor is not cleaned up on shutdown
- on startup a - with a counting up number is appended and written into the extensions.torlauncher.tmp_ipc_dir setting through I guess https://gitlab.torproject.org/tpo/applications/tor-browser/-/blob/tor-browser-102.8.0esr-12.5-1/toolkit/components/tor-launcher/TorLauncherUtil.jsm#L118
- the network.proxy.socks always points at /run/user/1000/Tor/ and the browser gets very confused about that


https://matrix.to/#/!NBBFPbiuttRgTqbrcY:nixos.org/$i9ZvKrwVRojYQ6s5AMSRGzphyo_wBp5aE_XTEhqnADs?via=nixos.org&via=matrix.org&via=nixos.dev

---

see https://github.com/SuperSandro2000/nixpkgs/commit/77342ddbfabbcbdc6a8eb7fc60752cd5f12bdf70 for a potential fix
