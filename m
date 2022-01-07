From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 14:31:07 +0000
Message-ID: <150548.rc780299314@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc780238541@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc780238541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r780299314
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    systemd.services.wireplumber.enable = config.services.pipewire.systemWide;
> +    systemd.user.services.wireplumber.enable = !config.services.pipewire.systemWide;
> +
> +    systemd.services.wireplumber.wantedBy = [ "pipewire.service" ];
> +    systemd.user.services.wireplumber.wantedBy = [ "pipewire.service" ];
> +
> +    assertions = [

Fixed anyway.
