From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 17:49:57 +0000
Message-ID: <166894.rc841997513@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc841127211@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc841127211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841997513
X-GitHub-Login: CameronNemo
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

alright I have moved all that.
