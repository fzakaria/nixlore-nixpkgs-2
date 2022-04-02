From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Sat, 02 Apr 2022 22:40:15 +0000
Message-ID: <166894.rc841127211@nixpkgs.nixlore.dev>
In-Reply-To: <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841127211
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +    systemd.services.envoy = {
> +      description = "Envoy reverse proxy";
> +      after = [ "network-online.target" ];
> +      requires = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig =
> +        let
> +          format = pkgs.formats.json { };

usually it's better to have this binding in the toplevel let of the module for maintainability. having the others in this let at the toplevel is also not unusual.
