From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Fri, 04 Nov 2022 12:03:36 +0000
Message-ID: <198991.rc1013946467@nixpkgs.nixlore.dev>
In-Reply-To: <198991.rc1012852329@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev> <198991.rc1012852329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#discussion_r1013946467
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -97,5 +133,68 @@ in
> [...]
> +          let
> +            # Helper script:
> +            # https://github.com/containerd/nerdctl/blob/884dc5480da0c4db5e2e18b008a9a7578af59b51/extras/rootless/containerd-rootless-setuptool.sh#L142-L147
> +            nsenterScript = pkgs.writeShellScript "nsenter"
> +              ''
> +                pid=$(cat "$XDG_RUNTIME_DIR/containerd-rootless/child_pid")
> +                exec nsenter --no-fork --wd="$(pwd)" --preserve-credentials -m -n -U -t "$pid" -- "$@"
> +              '';

I feel like that should live in `containerd-rootless.sh` since it's runtime rather than setup & the buildkit service you install doesn't use `containerd-rootless-setuptool.sh nsenter`
https://github.com/containerd/nerdctl/blob/main/extras/rootless/containerd-rootless-setuptool.sh#L265
