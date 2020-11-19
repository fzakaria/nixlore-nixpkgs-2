From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 15:47:25 +0000
Message-ID: <104094.rc526991888@nixpkgs.nixlore.dev>
In-Reply-To: <104094.rc526905186@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.rc526905186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r526991888
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/hidepid.nix b/nixos/modules/security/hidepid.nix
> @@ -23,5 +23,9 @@ with lib;
>  
>      boot.specialFileSystems."/proc".options = [ "hidepid=2" "gid=${toString config.ids.gids.proc}" ];
>      systemd.services.systemd-logind.serviceConfig.SupplementaryGroups = [ "proc" ];
> +
> +    # Disable cgroupsv2, which doesn't work with hidepid.
> +    # https://github.com/NixOS/nixpkgs/pull/104094#issuecomment-729996203
> +    systemd.unifiedCgroupHierarchy = false;

For now, I just disabled it where it caused breakage, so the test kept working without any config change. I'm happy to change things here, but don't think it needs to block this PR.
