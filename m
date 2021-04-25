From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Sun, 25 Apr 2021 19:05:04 +0000
Message-ID: <120069.c826373551@nixpkgs.nixlore.dev>
In-Reply-To: <120069@nixpkgs.nixlore.dev>
References: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069#issuecomment-826373551
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your logs say
```
Apr 25 13:41:55 cmp-nix1 systemd[1]: Starting Firewall...
Apr 25 13:41:57 cmp-nix1 systemd[1]: Finished Firewall.
```
so it does look like it works? Did you only add your forward config after you've rebooted? After doing a `nixos-rebuild boot` with the forward config and rebooting does it not work?

Looking at how `lockKernelModules` works, it only locks it after the firewall has loaded so you shouldn't even have to explicitly load anything IIUC. https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/nixos/modules/security/lock-kernel-modules.nix
