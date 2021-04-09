From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Fri, 09 Apr 2021 11:47:50 +0000
Message-ID: <118801.rc610563065@nixpkgs.nixlore.dev>
In-Reply-To: <118801.patch.03582eb6e3c6@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev> <118801.patch.03582eb6e3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#discussion_r610563065
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -95,6 +98,7 @@ in
>          ExecStart = concatStringsSep " \\\n " (
>            [
>              "${cfg.package}/bin/k3s ${cfg.role}"
> +            "--kubelet-arg=cgroup-driver=systemd"

This seems to break if docker was started with cgroupfs driver:

```
virtualisation.docker.extraOptions = "--exec-opt native.cgroupdriver=systemd";
```

seems to make it work again. This was on 20.09 so. I need to retest in unstable.
