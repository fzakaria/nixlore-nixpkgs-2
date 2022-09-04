From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediatomb: wait for network-online.target + fix test
Date: Sun, 04 Sep 2022 15:19:36 +0000
Message-ID: <156232.rc962330949@nixpkgs.nixlore.dev>
In-Reply-To: <156232.patch.f3e08ac0b1a1@nixpkgs.nixlore.dev>
References: <156232@nixpkgs.nixlore.dev> <156232.patch.f3e08ac0b1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156232#discussion_r962330949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -363,7 +363,9 @@ in {
>      in mkIf cfg.enable {
>      systemd.services.mediatomb = {
>        description = "${cfg.serverName} media Server";
> -      after = [ "network.target" ];
> +      # Gerbera might fail if the network interface is not available on startup, so use network-online.target
> +      # https://github.com/gerbera/gerbera/issues/1324
> +      after = [ "network-online.target" ];

```suggestion
      # Gerbera might fail if the network interface is not available on startup
      # https://github.com/gerbera/gerbera/issues/1324
      after = [ "network.target" "network-online.target" ];
```
