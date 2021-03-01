From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Mon, 01 Mar 2021 20:26:29 +0000
Message-ID: <114737.rc585025783@nixpkgs.nixlore.dev>
In-Reply-To: <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r585025783
X-GitHub-Login: zowoq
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

I think creating a `containerd` module would be better rather than adding it here, would also allow it to be used independent of k8s.
