From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd-networkd-wait-online` with `networking.useNetworkd` broken as of systemd 253.6
Date: Tue, 05 Mar 2024 20:19:18 +0000
Message-ID: <247608.c1979568085@nixpkgs.nixlore.dev>
In-Reply-To: <247608@nixpkgs.nixlore.dev>
References: <247608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247608#issuecomment-1979568085
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just run into this on the [latest](https://github.com/NixOS/nixpkgs/commit/b8697e57f10292a6165a20f03d2f42920dfaf973) nixos-unstable, this combination triggers the issue:
```
networking.useNetworkd = true;
networking.networkmanager.enable = true;
```

`systemd.network.wait-online.anyInterface = true;` doesn't help

https://github.com/NixOS/nixpkgs/pull/258680 was reverted in https://github.com/NixOS/nixpkgs/pull/283818
