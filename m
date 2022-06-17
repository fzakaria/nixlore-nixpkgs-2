From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: 1.23.6+k3s1 -> 1.24.1+k3s1
Date: Fri, 17 Jun 2022 00:16:55 +0000
Message-ID: <177790.rc899656416@nixpkgs.nixlore.dev>
In-Reply-To: <177790.rc898348004@nixpkgs.nixlore.dev>
References: <177790@nixpkgs.nixlore.dev> <177790.rc898348004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177790#discussion_r899656416
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -113,8 +110,8 @@ in
>          ExecStart = concatStringsSep " \\\n " (
>            [
>              "${cfg.package}/bin/k3s ${cfg.role}"
> -          ] ++ (optional cfg.docker "--docker")
> -          ++ (optional (cfg.docker && config.systemd.enableUnifiedCgroupHierarchy) "--kubelet-arg=cgroup-driver=systemd")
> +          ]
> +          ++ (optional (config.systemd.enableUnifiedCgroupHierarchy) "--kubelet-arg=cgroup-driver=systemd")

I think that this should be maintained.

Using systemd as cgroup driver keeps a single view of resources in a node, otherwise you end up with two, systemd for system process and cgroupfs for K8S.

Note that NixOS enables this by default, so we should rely on systemd only by default.

- https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/configure-cgroup-driver/
- https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/systemd.nix#L603
