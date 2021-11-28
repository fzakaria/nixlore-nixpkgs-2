From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openvpn: add network namespace support
Date: Sun, 28 Nov 2021 09:09:02 +0000
Message-ID: <109643.c981049905@nixpkgs.nixlore.dev>
In-Reply-To: <109643@nixpkgs.nixlore.dev>
References: <109643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643#issuecomment-981049905
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Enable the use of `PrivateNetwork=true` and `JoinsNetworkNamespace="netns-${netns}.service"` instead of only `NetworkNamespacePath="/var/run/netns/${netns}"`, by letting `systemd` create the network namespace and then registering it to `iproute` for convenience.
- [X] Add documentation, especially about the need to use `BindReadOnlyPaths = ["/etc/netns/${netns}/resolv.conf:/etc/resolv.conf"]` in each service joining the network namespace.
- [X] Make sure `openvpn`'s `up` script only truncates `/etc/netns/${netns}/resolv.conf` instead of removing it.
