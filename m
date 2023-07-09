From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:32:24 +0000
Message-ID: <224881.rc1257502380@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257502380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,344 @@
> [...]
> +          Group = cfg.group;
> +          AmbientCapabilities = [
> +            "CAP_NET_BIND_SERVICE"
> +            "CAP_NET_RAW"
> +            "CAP_NET_ADMIN"
> +            "CAP_SYS_NICE"
> +          ];
> +          ExecStart = "${cfg.package}/bin/pihole-FTL no-daemon -- --conf-file=${validatedDnsmasqConf}";

```suggestion
          ExecStart = "${lib.getExe cfg.package} no-daemon -- --conf-file=${validatedDnsmasqConf}";
```
you might need to set meta.mainProgram for this to work
