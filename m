From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 11:41:45 +0000
Message-ID: <150548.rc780212974@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc779962513@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc779962513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r780212974
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -0,0 +1,43 @@
> [...]
> +    services.pipewire.wireplumber = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "A modular session / policy manager for PipeWire";
> +      };
> +
> +      package = mkOption {

Is overlays > `package` options in modules a documented policy nowadays? If so, it makes sense to not have this option here at all and mark it deprecated in the pipewire module as well.
