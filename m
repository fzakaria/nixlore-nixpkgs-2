From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Tue, 02 Mar 2021 10:26:51 +0000
Message-ID: <114737.rc585444202@nixpkgs.nixlore.dev>
In-Reply-To: <114737.rc585025783@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.rc585025783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r585444202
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

Will look into separating this now.
