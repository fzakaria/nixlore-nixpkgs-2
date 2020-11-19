From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 15:49:35 +0000
Message-ID: <104094.rc526993531@nixpkgs.nixlore.dev>
In-Reply-To: <104094.rc526908599@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.rc526908599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r526993531
X-GitHub-Login: flokli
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

This currently doesn't work with k3s, and I'd expect people enabling k3s to want to have it working.
