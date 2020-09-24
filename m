From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: replace docker shim with CRI-O
Date: Thu, 24 Sep 2020 08:29:12 +0000
Message-ID: <96084.rc494133220@nixpkgs.nixlore.dev>
In-Reply-To: <96084.patch.f937c72c2758@nixpkgs.nixlore.dev>
References: <96084@nixpkgs.nixlore.dev> <96084.patch.f937c72c2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96084#discussion_r494133220
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -235,19 +226,12 @@ in
> [...]
> -
>        systemd.services.kubelet = {
>          description = "Kubernetes Kubelet Service";
>          wantedBy = [ "kubernetes.target" ];
> -        after = [ "network.target" "docker.service" "kube-apiserver.service" ];
> -        path = with pkgs; [ gitMinimal openssh docker utillinux iproute ethtool thin-provisioning-tools iptables socat ] ++ top.path;
> +        after = [ "network.target" "cri-o.service" "kube-apiserver.service" ];
> +        path = with pkgs; [ gitMinimal openssh cri-o utillinux iproute ethtool thin-provisioning-tools iptables socat ] ++ top.path;

Would need to use `config.virtualisation.cri-o.package` for the final wrapper that may include `extraPackages` from the `cri-o` module.
