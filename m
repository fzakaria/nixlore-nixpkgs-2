From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: drop warnings to improve evaluation time
Date: Sun, 02 Oct 2022 09:30:09 +0000
Message-ID: <193706.rc985209104@nixpkgs.nixlore.dev>
In-Reply-To: <193706.patch.1fb3cf83c726@nixpkgs.nixlore.dev>
References: <193706@nixpkgs.nixlore.dev> <193706.patch.1fb3cf83c726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193706#discussion_r985209104
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -411,30 +411,6 @@ in
> [...]
> -          let
> -            type = service.serviceConfig.Type or "";
> -            restart = service.serviceConfig.Restart or "no";
> -            hasDeprecated = builtins.hasAttr "StartLimitInterval" service.serviceConfig;
> -          in
> -            concatLists [
> -              (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
> -                "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

I think this warning can be removed without substitution, because man systemd.service allows this combination.
