From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Tue, 18 May 2021 12:32:28 +0000
Message-ID: <123466.rc634331557@nixpkgs.nixlore.dev>
In-Reply-To: <123466.rc634306720@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.rc634306720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r634331557
X-GitHub-Login: ctheune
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

That is a possibility, yes. I was under the (probably wrong) impression that the original change that introduced the units didn't really do anything helpful. I'd be happy to do it this way as well. I'm planning to consider adding more tests for the things that we expect to happen so we don't have to scratch our heads in the future. This may likely need a few days until I get around to adding more effort here, but I'll get to it. :)
