From: "mattvaughan" <mattvaughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Thu, 13 Jul 2023 04:57:54 +0000
Message-ID: <195777.c1633546490@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1633546490
X-GitHub-Login: mattvaughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this is the "fix": `sudo systemctl restart systemd-udev-trigger.service`
> 
> @colemickens That works well for me. Is there a way of doing this permanently in `configuration.nix`?

This seems to have solved the issue for me.

```
  system.activationScripts = with pkgs; {
    restart-udev = ''
      ${systemd}/bin/systemctl restart systemd-udev-trigger.service
    '';
  };
```
