From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/resolvconf: allow different implementations
Date: Tue, 21 Jun 2022 20:41:00 +0000
Message-ID: <166308.c1162327206@nixpkgs.nixlore.dev>
In-Reply-To: <166308@nixpkgs.nixlore.dev>
References: <166308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166308#issuecomment-1162327206
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for chiming in here with my issue. I have a similar issue like #139526, but just with systemd-resolved and dhcpcd (on NixOS 22.05). dhcpcd has openresolv earlier in the PATH than systemd's resolvconf implementation. The log shows
```
resolvconf is disabled on this system but was used anyway:
/nix/store/90ih[...]-openresolv-3.12.0/sbin/.resolvconf-wrapped -a eno1.ra
```
Resolvconf is disabled, as I want to use systemd-resolved.

I guess this PR tries to fix that. I am just not sure if this PR sets the resolvconf package automatically depending on `services.resolved.enable` and `networking.resolvconf.enable`.
I would expect such automatism from the very good NixOS :smile:
