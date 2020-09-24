From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: replace docker shim with CRI-O
Date: Thu, 24 Sep 2020 09:17:33 +0000
Message-ID: <96084.rc494164307@nixpkgs.nixlore.dev>
In-Reply-To: <96084.patch.f937c72c2758@nixpkgs.nixlore.dev>
References: <96084@nixpkgs.nixlore.dev> <96084.patch.f937c72c2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96084#discussion_r494164307
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/addons/dashboard.nix b/nixos/modules/services/cluster/kubernetes/addons/dashboard.nix
> @@ -46,20 +46,16 @@ in {
> [...]
>  
>      image = mkOption {
> -      description = "Docker image to seed for the kubernetes dashboard container.";
> +      description = "Container image to be used the kubernetes dashboard.";
>        type = types.attrs;
>        default = {
>          imageName = "k8s.gcr.io/kubernetes-dashboard-amd64";
> -        imageDigest = "sha256:0ae6b69432e78069c5ce2bcde0fe409c5c4d6f0f4d9cd50a17974fea38898747";

Naive question: Any reason for not having the imageDigest anymore ?
