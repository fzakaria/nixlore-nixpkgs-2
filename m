From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: use config files in /etc/dbus-1/
Date: Fri, 29 Apr 2022 10:12:26 +0000
Message-ID: <170888.c1113140467@nixpkgs.nixlore.dev>
In-Reply-To: <170888@nixpkgs.nixlore.dev>
References: <170888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170888#issuecomment-1113140467
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, to replace dbus with dbus-broker, you need the following 3 lines in /etc/nixos/configuration.nix :
```
  systemd.packages = [ pkgs.dbus-broker ];
  systemd.services.dbus-broker.aliases = [ "dbus.service" ];
  systemd.user.services.dbus-broker.aliases = [ "dbus.service" ];
```
