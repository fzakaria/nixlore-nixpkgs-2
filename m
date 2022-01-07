From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 09:58:09 +0000
Message-ID: <150548.rc780153089@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc779962513@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc779962513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r780153089
X-GitHub-Login: K900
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

Not really, but pipewire-media-session has it, so I thought it should be here for consistency as well. Also, wireplumber is (sort of) a library, so it's possible other things will start depending on it at some point.
