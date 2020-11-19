From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 14:00:46 +0000
Message-ID: <104094.rc526908599@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.5d45f269aac3@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.5d45f269aac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r526908599
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -76,6 +76,10 @@ in
>        enable = mkDefault true;
>      };
>  
> +    # TODO: disable this once k3s supports cgroupsv2, either by docker
> +    # supporting it, or their bundled containerd
> +    systemd.unifiedCgroupHierarchy = false;
> +

Same as above, these exceptions are definitely useful and we should have them (at least until these things hopefully get fixed), but IMO they are worth documenting.
