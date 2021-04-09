From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Fri, 09 Apr 2021 12:08:12 +0000
Message-ID: <118801.rc610574608@nixpkgs.nixlore.dev>
In-Reply-To: <118801.rc610563065@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev> <118801.rc610563065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#discussion_r610574608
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

TL;DR this is not supported by k3s also see https://github.com/k3s-io/k3s/issues/797 and https://github.com/k3s-io/k3s/blob/8a9c8675c2a16591e13a655617acdb1e75d3962b/pkg/daemons/agent/agent.go#L65
