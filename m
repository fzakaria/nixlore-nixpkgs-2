From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell is slow to start
Date: Wed, 26 Jan 2022 10:41:00 +0000
Message-ID: <156830.c1022075712@nixpkgs.nixlore.dev>
In-Reply-To: <156830@nixpkgs.nixlore.dev>
References: <156830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156830#issuecomment-1022075712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try to enable more debug info with:

```nix
services.xserver.displayManager.gdm.debug = true;
services.xserver.desktopManager.gnome.debug = true;
```

but it might just be a slow IO when everything is being looked up in `XDG_DATA_DIRS` & co.
