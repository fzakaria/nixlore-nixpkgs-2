From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Wed, 02 Jun 2021 23:23:15 +0000
Message-ID: <106465.rc644381036@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc643851076@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc643851076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r644381036
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  config = {
> +    services.dbus.packages = [ pkgs.globalprotect-openconnect ];
> +
> +    systemd.services.gpservice = {
> +      description = "GlobalProtect openconnect DBus service";
> +      serviceConfig = {
> +        Environment="\"LANG=en_US.utf8\"";

Test was quicker than I thought it would be; it works without it, so I've removed it.
