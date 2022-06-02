From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 20:40:45 +0000
Message-ID: <173937.rc888395624@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888279948@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888279948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888395624
X-GitHub-Login: KFearsoff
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

I think you're right, the default is `/var/empty`. It's more like, I don't understand the benefit of assigning a home to the system user. Would that solve the issue of configs currently not being saved?
