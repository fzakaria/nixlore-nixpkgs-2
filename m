From: "DerSaidin" <DerSaidin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad 2021.1 cannot connect to server
Date: Thu, 05 Aug 2021 07:30:55 +0000
Message-ID: <113589.c893233499@nixpkgs.nixlore.dev>
In-Reply-To: <113589@nixpkgs.nixlore.dev>
References: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589#issuecomment-893233499
X-GitHub-Login: DerSaidin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to workarounds in this issue.

To summarize for anyone else wanting to setup mullvad VPN on NixOS (as of 2021-08-04)...

1) Add the following to `/etc/nixos/configuration.nix`:
```
  networking.firewall.checkReversePath = "loose";
  networking.wireguard.enable = true;
  services.mullvad-vpn.enable = true;
```

2) `nixos-rebuild switch` and `reboot`.

3) `nix-shell -i mullvad-vpn`

4) Follow https://mullvad.net/en/help/how-use-mullvad-cli/
