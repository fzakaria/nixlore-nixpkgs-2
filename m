From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: drop warnings to improve evaluation time
Date: Sun, 02 Oct 2022 09:31:50 +0000
Message-ID: <193706.rc985209264@nixpkgs.nixlore.dev>
In-Reply-To: <193706.patch.1fb3cf83c726@nixpkgs.nixlore.dev>
References: <193706@nixpkgs.nixlore.dev> <193706.patch.1fb3cf83c726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193706#discussion_r985209264
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -411,30 +411,6 @@ in
> [...]
> -              (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
> -                "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"
> -              )
> -              (optional hasDeprecated
> -                "Service '${name}.service' uses the attribute 'StartLimitInterval' in the Service section, which is deprecated. See https://github.com/NixOS/nixpkgs/issues/45786."
> -              )
> -              (optional (service.reloadIfChanged && service.reloadTriggers != [])
> -                "Service '${name}.service' has both 'reloadIfChanged' and 'reloadTriggers' set. This is probably not what you want, because 'reloadTriggers' behave the same whay as 'restartTriggers' if 'reloadIfChanged' is set."

I do not know what happens when both is set. Never the less, I do not understand this warning, since I do not know how restartTriggers behave when reloadIfChanged is set.
