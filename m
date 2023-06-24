From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: implement systemd.network-wait-online.ignore option
Date: Sat, 24 Jun 2023 09:42:24 +0000
Message-ID: <238939.rc1240668369@nixpkgs.nixlore.dev>
In-Reply-To: <238939.patch.03816b4dc6bd@nixpkgs.nixlore.dev>
References: <238939@nixpkgs.nixlore.dev> <238939.patch.03816b4dc6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238939#discussion_r1240668369
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -606,6 +615,16 @@ in
>      systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
>      systemd.services.systemd-importd.environment = proxy_env;
>      systemd.services.systemd-pstore.wantedBy = [ "sysinit.target" ]; # see #81138
> +    systemd.services.systemd-networkd-wait-online.serviceConfig.ExecStart = mkIf
> +      (0 != length config.systemd.network-wait-online.ignore) [

(nit) `config.systemd.network-wait-online.ignore != []` may be a little bit more lightweight to evaluate.
