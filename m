From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant complains of missing `bluetoothctl`
Date: Mon, 19 Jun 2023 22:06:41 +0000
Message-ID: <211879.c1597821159@nixpkgs.nixlore.dev>
In-Reply-To: <211879@nixpkgs.nixlore.dev>
References: <211879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211879#issuecomment-1597821159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try the following?

```nix
{ pkgs }:
{
  systemd.services.home-assistant.path = with pkgs; [ bluez ];
}
```

Bluez can be controlled via dbus, and I guess that is what bluetoothctl is doing. Not sure what permission are required for that though.
