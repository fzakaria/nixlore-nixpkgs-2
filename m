From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 21:13:37 +0000
Message-ID: <169116.rc1163340703@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.859823465102@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.859823465102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163340703
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -111,6 +115,21 @@ in
> [...]
> +        users.messagebus = {};
> +        groups.messagebus = {};
> +        contents."/etc/dbus-1".source = pkgs.makeDBusConf {
> +          inherit (cfg) apparmor;
> +          suidHelper = "/bin/false";
> +          serviceDirectories = [pkgs.dbus];
> +        };
> +        packages = [pkgs.dbus];

Formatting
