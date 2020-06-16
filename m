From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Update warning for restarting oneshots
Date: Tue, 16 Jun 2020 20:07:16 +0000
Message-ID: <90604.rc441111334@nixpkgs.nixlore.dev>
In-Reply-To: <90604.rc440858375@nixpkgs.nixlore.dev>
References: <90604@nixpkgs.nixlore.dev> <90604.rc440858375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90604#discussion_r441111334
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -826,8 +826,13 @@ in
> [...]
> -      optional (service.serviceConfig.Type or "" == "oneshot" && service.serviceConfig.Restart or "no" != "no")
> -        "Service ‘${name}.service’ with ‘Type=oneshot’ must have ‘Restart=no’") cfg.services);
> +      let
> +        type = service.serviceConfig.Type or "";
> +        restart = service.serviceConfig.Restart or "no";
> +      in optional
> +      (type == "oneshot" && (restart == "always" || restart == "on-success"))
> +      "Service ‘${name}.service’ with ‘Type=oneshot’ cannot have ‘Restart=always’ or ‘Restart=on-success’")

Well that is just the typography from before, but yeah, of course.
