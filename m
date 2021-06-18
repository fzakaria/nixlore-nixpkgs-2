From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Fri, 18 Jun 2021 21:48:41 +0000
Message-ID: <123466.rc654689992@nixpkgs.nixlore.dev>
In-Reply-To: <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r654689992
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -1,17 +1,50 @@
> [...]
> +    }
> +
> +    (mkIf cfg.monitor.enable
> +        {
> +          systemd.services.mdadm-monitor = {
> +            description = "Monitor RAID disks";
> +            wantedBy = [ "multi-user.target" ];
> +            script = "${pkgs.mdadm}/bin/mdadm --monitor -m ${assert cfg.adminAddr != null; cfg.adminAddr} --scan";

This should use a NixOS assertion rather than a raw `assert`, as it makes the user experience better. You can find more information about NixOS assertions here: https://nixos.org/manual/nixos/stable/index.html#sec-assertions
