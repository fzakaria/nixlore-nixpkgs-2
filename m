From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Thu, 23 Mar 2023 13:14:13 +0000
Message-ID: <222617.rc1146180590@nixpkgs.nixlore.dev>
In-Reply-To: <222617.patch.8df62ec46c28@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.patch.8df62ec46c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1146180590
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -0,0 +1,153 @@
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.esphome;
> +      defaultText = literalExpression "pkgs.esphome";
> +      description = mdDoc "The package to use for the esphome command.";
> +    };
> +
> +    enableUnixSocket = mkOption {

The description says: "... instead of the TCP port" . The wording "enable" sound to me like it would be listening on the unix socket in addition to the tcp socket. Should we rather use `useUnixSocket` instead ?
