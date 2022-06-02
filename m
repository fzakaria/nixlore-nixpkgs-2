From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 20:34:27 +0000
Message-ID: <173937.rc888390703@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888279948@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888279948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888390703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn3.nix b/nixos/modules/services/networking/openvpn3.nix
> @@ -0,0 +1,34 @@
> [...]
> +  config = mkIf cfg.client.enable {
> +    services.dbus.packages = [
> +      pkgs.openvpn3
> +    ];
> +
> +    users.users.openvpn = {
> +      isSystemUser = true;
> +      group = "openvpn";

🤔 could be that the default is ``/var/empty``. I thought that was different.
