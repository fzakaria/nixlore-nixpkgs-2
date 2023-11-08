From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubo: default installation gives `null` `API` field instead of some unix domain socket
Date: Wed, 08 Nov 2023 01:41:00 +0000
Message-ID: <248447.c1800866545@nixpkgs.nixlore.dev>
In-Reply-To: <248447@nixpkgs.nixlore.dev>
References: <248447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248447#issuecomment-1800866545
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me too on first installation, the reason was that systemd couldn’t bind port 8080 because it is already in use by another service, then started Kubo anyways. So my theory is that Kubo checks if there was a socket made available by systemd and if there was none falls back to trying to read the listen address from the config (which is then null) and then panics in the observed way.

For anyone else affected by this, run `systemctl status ipfs-api.socket ipfs-gateway.socket` and check if both sockets were correctly bound when Kubo crashes in this way.
