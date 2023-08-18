From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-agent: init module from distrobuilder generator
Date: Fri, 18 Aug 2023 18:01:33 +0000
Message-ID: <248398.rc1298719085@nixpkgs.nixlore.dev>
In-Reply-To: <248398.patch.00d5b2882681@nixpkgs.nixlore.dev>
References: <248398@nixpkgs.nixlore.dev> <248398.patch.00d5b2882681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248398#discussion_r1298719085
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd-agent.nix b/nixos/modules/virtualisation/lxd-agent.nix
> @@ -0,0 +1,91 @@
> [...]
> +      # avoid killing nixos-rebuild switch when executed through lxc exec
> +      stopIfChanged = false;
> +
> +      unitConfig = {
> +        Description = "LXD - agent";
> +        Documentation = "https://documentation.ubuntu.com/lxd/en/latest";
> +        ConditionPathExists = "/dev/virtio-ports/org.linuxcontainers.lxd";
> +        Before = lib.optionals config.services.cloud-init.enable ["cloud-init.target" "cloud-init.service" "cloud-init-local.service"];

```suggestion
        Before = lib.optionals config.services.cloud-init.enable [ "cloud-init.target" "cloud-init.service" "cloud-init-local.service" ];
```
