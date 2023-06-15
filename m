From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add `allowDHCP` option
Date: Thu, 15 Jun 2023 09:20:47 +0000
Message-ID: <209068.rc1230713672@nixpkgs.nixlore.dev>
In-Reply-To: <209068.patch.59207cc93015@nixpkgs.nixlore.dev>
References: <209068@nixpkgs.nixlore.dev> <209068.patch.59207cc93015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209068#discussion_r1230713672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -147,7 +161,7 @@ in
>        serviceConfig = {
>          DynamicUser = true;
>          ExecStart = "${pkgs.adguardhome}/bin/adguardhome ${args}";
> -        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ] ++ (optionals cfg.allowDHCP [ "CAP_NET_RAW" ]);

```suggestion
        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ] ++ optionals cfg.allowDHCP [ "CAP_NET_RAW" ];
```
