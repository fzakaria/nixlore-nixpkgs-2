From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/*: add trivial defaultText to options where applicable
Date: Fri, 03 Dec 2021 18:08:34 +0000
Message-ID: <147441.rc762145090@nixpkgs.nixlore.dev>
In-Reply-To: <147441.patch.25124556397b@nixpkgs.nixlore.dev>
References: <147441@nixpkgs.nixlore.dev> <147441.patch.25124556397b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147441#discussion_r762145090
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -169,12 +170,14 @@ in
> [...]
> +            defaultText = literalExpression "config.services.xserver.enable";
>              type = types.bool;
>              description = "Whenever to send X11 xmessage notifications.";
>            };
>  
>            display = mkOption {
>              default = ":${toString config.services.xserver.display}";
> +            defaultText = literalExpression ''":''${toString config.services.xserver.display}"'';

IMO The type conversion probably doesn't matter when you're reading the manual.
