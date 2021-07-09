From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Fri, 09 Jul 2021 17:09:12 +0000
Message-ID: <129468.rc667096187@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc665821867@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc665821867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r667096187
X-GitHub-Login: mweinelt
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

The permissions could be changed when litestream is enabled, either by Grafana or in a privileged manner by Litestream. Grafana does not enforce the permissions but will warn about them not matching:

https://github.com/grafana/grafana/blob/dc3e17b/pkg/services/sqlstore/sqlstore.go#L318-L321

If the permissions would be modified to 660 then group permissions would be sufficient, litestream could possibly run with

```nix
preStart = "+" + pkgs.writeShellScript "grant-grafana-db-permissions" ''
  chmod -v 0660 /var/lib/grafana/grafana.db
'';
serviceConfig = { 
  DynamicUser = true;
  User = "litestream";
  SupplementaryGroups = [
    "grafana"
  ];
};
```

No other great ideas, but indeed services really should not run as root.
