From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Mon, 10 Apr 2023 22:33:40 +0000
Message-ID: <180175.c1502421373@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-1502421373
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep confirming what @pinpox  said: 
```
updating GRUB 2 menu...
NOT restarting the following changed units: systemd-udevd.service
```

Still seeing the issue on HEAD. Disabling wait-online like mentioned previously fixes nixos-rebuild.
```
systemd.services.NetworkManager-wait-online.enable = lib.mkForce false;
systemd.services.systemd-networkd-wait-online.enable = lib.mkForce false;
```
