From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Tue, 18 May 2021 11:57:09 +0000
Message-ID: <123466.rc634306720@nixpkgs.nixlore.dev>
In-Reply-To: <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r634306720
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -1,17 +1,50 @@
> [...]
> +
> +    (mkIf cfg.monitor.enable
> +        {
> +          systemd.services.mdadm-monitor = {
> +            description = "Monitor RAID disks";
> +            wantedBy = [ "multi-user.target" ];
> +            script = "${pkgs.mdadm}/bin/mdadm --monitor -m ${assert cfg.adminAddr != null; cfg.adminAddr} --scan";
> +          };

Wouldn't it have worked equally well to **not** remove the `systemd` units from the package, and instead use this:

```
systemd.services.mdadm-monitor = {
  wantedBy = [ "multi-user.target" ];
  environment.MDADM_MONITOR_ARGS = "-m ${assert cfg.adminAddr != null; cfg.adminAddr} --scan";
};
```

Additionally we could create an option like `systemd.services.monitor.extraArgs` and rewrite the above `environment` directive as such:

```
environment.MDADM_MONITOR_ARGS = "-m ${assert cfg.adminAddr != null; cfg.adminAddr} --scan " + (lib.concatMapStringsSep " " cfg.monitor.extraArgs);
```
