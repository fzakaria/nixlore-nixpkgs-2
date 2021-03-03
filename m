From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Wed, 03 Mar 2021 08:59:46 +0000
Message-ID: <114737.rc586232169@nixpkgs.nixlore.dev>
In-Reply-To: <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r586232169
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -279,6 +296,8 @@ in {
>        # dns addon is enabled by default
>        services.kubernetes.addons.dns.enable = mkDefault true;
>  
> +      environment.systemPackages = [pkgs.containerd];

This probably need to be moved to the `containerd` module.
