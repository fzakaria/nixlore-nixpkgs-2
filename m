From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns support for nss does not work when networkd is enabled
Date: Sun, 13 Jun 2021 21:54:34 +0000
Message-ID: <98050.c860275283@nixpkgs.nixlore.dev>
In-Reply-To: <98050@nixpkgs.nixlore.dev>
References: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050#issuecomment-860275283
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a machine with the same config accessible right now, but I think this behavior might be expected. mDNS resolution with Avahi uses NSS, while `resolvectl` only goes through `systemd-resolved`, which doesn't do mDNS resolution with your config. It works without `.local` using LLMNR (basically Microsoft's version of mDNS), which is apparently enabled in your config (edit: it looks to be [enabled by default](https://www.freedesktop.org/software/systemd/man/systemd.network.html#LLMNR=)). I think resolving the local machine works due to special handling with systemd-resolved.

Does `ping othermachine.local` work?
