From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 10 Nov 2025 11:22:54 +0000
Message-ID: <216245.rc2510072292@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2510072292
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,67 @@
> [...]
> +        ];
> +      in
> +      {
> +        description = "Enable the infrared emitter";
> +        preStart = ''
> +          modprobe uvcvideo
> +          sleep 1
> +        '';

I've added this to match https://github.com/EmixamPP/linux-enable-ir-emitter/blob/master/boot_service/systemd/linux-enable-ir-emitter.service after having the program fail to detect the IR camera until a service restart. Possibly makes sense to remove the dependency on `dev-${cfg.device}.device` since linux-enable-ir-emitter looks in `/sys`, not `/dev`.
