From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Fri, 09 Jul 2021 16:05:24 +0000
Message-ID: <129468.rc667059126@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc665821867@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc665821867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r667059126
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream.nix b/nixos/modules/services/network-filesystems/litestream.nix
> @@ -0,0 +1,57 @@
> [...]
> +    systemd.services.litestream = {
> +      description = "Litestream";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      script = ''
> +        exec ${cfg.package}/bin/litestream replicate
> +      '';
> +      serviceConfig = {

Initially I run this service with a dedicated user but it didn't work with grafana. The default grafana db file permission is `0640` [1]. User running litestream service needs r+w permission to the db file so adding them to grafana group doesn't work. What would be the best approach to make sure that user has required permission? I'm sure grafana isn't the only service creating db files with `0640` permission.

[1] https://github.com/grafana/grafana/blob/dc3e17b/pkg/services/sqlstore/sqlstore.go#L302
