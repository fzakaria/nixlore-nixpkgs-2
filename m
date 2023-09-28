From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome/xkb-settings: init
Date: Thu, 28 Sep 2023 13:27:49 +0000
Message-ID: <257837.rc1340158653@nixpkgs.nixlore.dev>
In-Reply-To: <257837.patch.3e32c392d477@nixpkgs.nixlore.dev>
References: <257837@nixpkgs.nixlore.dev> <257837.patch.3e32c392d477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257837#discussion_r1340158653
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/xkb-settings.nix b/nixos/modules/services/desktops/gnome/xkb-settings.nix
> @@ -0,0 +1,91 @@
> [...]
> +      dconf = {
> +        profiles = {
> +          user = {
> +            databases = [
> +              {
> +                # Disallow changing the input settings in Control Center since unlike with NixOS options,
> +                # there is no merging between databases and user-db would just replace this.
> +                lockAll = true;

I like that locking is per database so this module will not accidentally lock keys defined in other modules.
