From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptime-kuma: add ping in path
Date: Sun, 22 Jan 2023 16:58:54 +0000
Message-ID: <212001.rc1083499671@nixpkgs.nixlore.dev>
In-Reply-To: <212001.patch.798525803cc8@nixpkgs.nixlore.dev>
References: <212001@nixpkgs.nixlore.dev> <212001.patch.798525803cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212001#discussion_r1083499671
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -48,7 +48,7 @@ in
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>        environment = cfg.settings;
> -      path = lib.mkIf cfg.appriseSupport (with pkgs; [ apprise ]);
> +      path = with pkgs; [ unixtools.ping ] ++ (if cfg.appriseSupport then [ apprise ] else [ ]);

```suggestion
      path = with pkgs; [ unixtools.ping ] ++ (lib.optional cfg.appriseSupport apprise);
```
