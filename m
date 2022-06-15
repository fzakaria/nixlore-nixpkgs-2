From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: 1.23.6+k3s1 -> 1.24.1+k3s1
Date: Wed, 15 Jun 2022 19:43:46 +0000
Message-ID: <177790.rc898348004@nixpkgs.nixlore.dev>
In-Reply-To: <177790.patch.a6a0c4476025@nixpkgs.nixlore.dev>
References: <177790@nixpkgs.nixlore.dev> <177790.patch.a6a0c4476025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177790#discussion_r898348004
X-GitHub-Login: superherointj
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

```suggestion
          ++ (optional (config.systemd.enableUnifiedCgroupHierarchy) "--kubelet-arg=cgroup-driver=systemd")
```

@euank Should this be removed?
