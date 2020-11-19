From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 13:56:01 +0000
Message-ID: <104094.rc526905186@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r526905186
X-GitHub-Login: ajs124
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

I'm wondering which option we want to take precedent. As in, which is more important, hidepid or unified cgroups?

In the end it's probably up to the specific user e.g. in our case we use both, but add all non-system users to the proc group, which also seems to work.

This should maybe also be documented, e.g. in the release notes entry, mention "except when security.hideProcessInformation is enabled, due to incompatibilities" or something like that.
