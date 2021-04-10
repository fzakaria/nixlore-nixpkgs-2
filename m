From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Sat, 10 Apr 2021 20:03:05 +0000
Message-ID: <118801.rc611087298@nixpkgs.nixlore.dev>
In-Reply-To: <118801.rc610561781@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev> <118801.rc610561781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#discussion_r611087298
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -77,14 +81,13 @@ in
>        enable = mkDefault true;
>      };
>  
> -    # TODO: disable this once k3s supports cgroupsv2, either by docker
> -    # supporting it, or their bundled containerd
> -    systemd.enableUnifiedCgroupHierarchy = false;

As of [this PR](https://github.com/NixOS/nixpkgs/pull/114215), k3s does work with unified cgroups, though you also have to get a flag right (I think just making the kubelet cgroup driver systemd)

I've been meaning to make a separate PR to change it over to defaulting to unified cgroups.

I think it'll require release notes since it's a breaking change, so it's probably worth keeping isolated in its own PR separate from this one.
