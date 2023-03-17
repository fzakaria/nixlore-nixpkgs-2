From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Fri, 17 Mar 2023 08:40:43 +0000
Message-ID: <180175.c1473408913@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-1473408913
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been tripping over this bug for quite some time now and it is annoying for users. As mentioned above, the error can be worked around with:

```nix
systemd.services.NetworkManager-wait-online.enable = lib.mkForce false;
systemd.services.systemd-networkd-wait-online.enable = lib.mkForce false;
```
I was concernd if there might be other dependencies or services that require this to be enabled, so I grepped through nixpkgs for both. These are the mentions:

### NetworkManager-wait-online.service
- [modules/networkmanager](https://github.com/NixOS/nixpkgs/blob/d23ce12697472b962de77f05bf28ebb1139f7b6a/nixos/modules/services/networking/networkmanager.nix#L478-L480) The actual definition of this service
- [pkgs.hqplayerd](https://github.com/NixOS/nixpkgs/blob/5b9f09ee63715405f7addd10625d2a68f7f9e62a/pkgs/servers/hqplayerd/default.nix#L96) can probably be removed

### systemd-networkd-wait-online.service
- [modules/system/boot/networkd](https://github.com/NixOS/nixpkgs/blob/d23ce12697472b962de77f05bf28ebb1139f7b6a/nixos/modules/system/boot/networkd.nix#L1904) Service devinition
- Used in various nixos tests, which should not be relevant to normal operation of the system (?)
  - nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
  - nixos/tests/kea.nix
  - nixos/tests/systemd-networkd.nix
  - nixos/tests/systemd-bpf.nix
  - nixos/tests/systemd-networkd-dhcpserver.nix

### TL;DR

Upon first look the usage of these two services seem minimal to me and they are causing more problems that doing good. Agreeing with @domenkozar's proposal, I'd vote to disable them per default. If this is agreed upon, I can submit a PR
