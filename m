From: "EvgenyNerush" <EvgenyNerush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager properly
Date: Sun, 25 Sep 2022 16:56:42 +0000
Message-ID: <185761.c1257233969@nixpkgs.nixlore.dev>
In-Reply-To: <185761@nixpkgs.nixlore.dev>
References: <185761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185761#issuecomment-1257233969
X-GitHub-Login: EvgenyNerush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is solved. The packages `networkmanager`, `strongswanNM` and `networkmanager_strongswan` should be properly added to `/etc/nixos/configuration.nix`:

```bash
  services.dbus.packages = [ pkgs.networkmanager pkgs.strongswanNM ];
  networking.networkmanager = {
    enable = true;
    plugins = [ pkgs.networkmanager_strongswan ];
  };
```

Then VPN can be configured in GUI and works properly.
