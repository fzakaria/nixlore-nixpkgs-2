From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Mon, 29 Apr 2024 06:28:59 +0000
Message-ID: <205165.rc1582591143@nixpkgs.nixlore.dev>
In-Reply-To: <205165.patch.f7d9f11c74ce@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev> <205165.patch.f7d9f11c74ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#discussion_r1582591143
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -184,13 +184,15 @@ let
>          isSystemUser = true;
>          inherit (conf) group;
>        });
> -      users.groups = (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {
> -        "${name}-exporter" = {};
> -      });
> +      users.groups."${name}-exporter" = (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {});

```suggestion
      users.groups."${name}-exporter" = mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {};
```
