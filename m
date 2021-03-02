From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Tue, 02 Mar 2021 13:43:41 +0000
Message-ID: <114737.rc585574593@nixpkgs.nixlore.dev>
In-Reply-To: <114737.rc585025783@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.rc585025783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r585574593
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -222,14 +245,27 @@ in {
> [...]
> -        enable = mkDefault true;
> -
> -        # kubernetes needs access to logs
> -        logDriver = mkDefault "json-file";
> -
> -        # iptables must be disabled for kubernetes
> -        extraOptions = "--iptables=false --ip-masq=false";
> +      systemd.services.containerd =

First version separate module here (7fc7d420b32f8dae291990a8ef5f6670a98f43d4)
