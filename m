From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd-networkd-wait-online` with `networking.useNetworkd` broken as of systemd 253.6
Date: Mon, 23 Dec 2024 07:24:08 +0000
Message-ID: <247608.c2559061780@nixpkgs.nixlore.dev>
In-Reply-To: <247608@nixpkgs.nixlore.dev>
References: <247608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247608#issuecomment-2559061780
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is the solution to default to `systemd.network.wait-online.enable = false;` if `networking.useNetworkd = true`?

Also, not sure if related, but the documentation for `boot.initrd.systemd.network.wait-online.enable` says

> systemd-networkd-wait-online can timeout and fail if there are no network interfaces available for it to manage. When systemd-networkd is enabled but a different service is responsible for managing the system’s internet connection (for example, NetworkManager or connman are used to manage WiFi connections), this service is unnecessary and can be disabled.

So does this mean we should not "wait online" when `networking.useNetworkd && networking.networkmanager.enable`?
