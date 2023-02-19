From: "facutuesca" <facutuesca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Sun, 19 Feb 2023 14:49:45 +0000
Message-ID: <206630.c1436008585@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1436008585
X-GitHub-Login: facutuesca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone looking for a workaround for fixing `services.nextcloud-client` until the [actual bug](https://github.com/nix-community/home-manager/issues/3628#issuecomment-1407798125) is fixed, I got it working by overriding the systemd service config so that `nextcloud-client` is started after `graphical-session.target` (instead of [`graphical-session-pre.target`](https://github.com/nix-community/home-manager/blob/2cb27c79117a2a75ff3416c3199a2dc57af6a527/modules/services/nextcloud-client.nix#L39))

```nix
{
  services.nextcloud-client.enable = true;
  
  systemd.user.services.nextcloud-client = {
    Unit = {
      After = pkgs.lib.mkForce "graphical-session.target"; 
    };
  };
}
```
