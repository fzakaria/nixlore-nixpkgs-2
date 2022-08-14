From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Sun, 14 Aug 2022 17:30:02 +0000
Message-ID: <186536.rc945320833@nixpkgs.nixlore.dev>
In-Reply-To: <186536.rc945233002@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev> <186536.rc945233002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#discussion_r945320833
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spice-webdavd.nix b/nixos/modules/services/misc/spice-webdavd.nix
> @@ -0,0 +1,34 @@
> [...]
> +    systemd.services.spice-webdavd = {
> +      description = "spice-webdav proxy daemon";
> +      requires = [ "dbus.service" "avahi-daemon.service" ];
> +      after = [ "dbus.service" "avahi-daemon.service" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.phodav}/bin/spice-webdavd -p 9843";

Added.
