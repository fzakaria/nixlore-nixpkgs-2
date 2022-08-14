From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Sun, 14 Aug 2022 05:52:13 +0000
Message-ID: <186536.rc945233002@nixpkgs.nixlore.dev>
In-Reply-To: <186536.patch.9c52987b51dc@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev> <186536.patch.9c52987b51dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#discussion_r945233002
X-GitHub-Login: ckiee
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

Don't directly reference a package, use a [package option](https://github.com/nixos/nixpkgs/blob/d8e52b5b53cf58babb1f48c9e7e28ab0a198a219/nixos/modules/services/games/minecraft-server.nix#L153). 

(i write this after having to add that to [tw](https://github.com/nixos/nixpkgs/commit/5e1bb704103)o [modules](https://github.com/nixos/nixpkgs/commit/6f7b6952325) recently so I could [patc](https://github.com/ckiee/nixfiles/blob/62c5cc485c2310e6b13daa76151651fa1748cab3/modules/services/gitd/default.nix#L115)h [them](https://github.com/ckiee/nixfiles/blob/62c5cc485c2310e6b13daa76151651fa1748cab3/modules/services/gitd/default.nix#L7))
