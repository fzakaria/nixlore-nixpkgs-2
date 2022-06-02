From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 21:08:06 +0000
Message-ID: <173937.rc888414633@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888279948@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888279948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888414633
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

It appears that the resulting derivation has `var` directory, which it uses instead of the system's `var` directory. That's probably why configurations don't get saved: you can't really write to a Nix store. How would I go about solving that issue?
